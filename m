From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] discourse: 2.7.5 -> 2.7.7, plugin updates and fixes
Date: Fri, 13 Aug 2021 02:58:41 +0000
Message-ID: <133611.rc688210636@nixpkgs.nixlore.dev>
In-Reply-To: <133611.patch.d1a63bf19c6c@nixpkgs.nixlore.dev>
References: <133611@nixpkgs.nixlore.dev> <133611.patch.d1a63bf19c6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133611#discussion_r688210636
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/plugins/discourse-calendar/Gemfile b/pkgs/servers/web-apps/discourse/plugins/discourse-calendar/Gemfile
> @@ -2,4 +2,7 @@
>  
>  source "https://rubygems.org"
>  
> +git_source(:github) { |repo_name| "https://github.com/#{repo_name}" }

@talyz Looks like maybe it is unnecessary with bundler 2: https://github.com/rubygems/bundler/issues/5476 Is there some other reason it is needed?
