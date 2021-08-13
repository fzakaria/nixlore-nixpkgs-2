From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] discourse: 2.7.5 -> 2.7.7, plugin updates and fixes
Date: Fri, 13 Aug 2021 10:30:07 +0000
Message-ID: <133611.rc688412551@nixpkgs.nixlore.dev>
In-Reply-To: <133611.rc688210636@nixpkgs.nixlore.dev>
References: <133611@nixpkgs.nixlore.dev> <133611.rc688210636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133611#discussion_r688412551
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/plugins/discourse-calendar/Gemfile b/pkgs/servers/web-apps/discourse/plugins/discourse-calendar/Gemfile
> @@ -2,4 +2,7 @@
>  
>  source "https://rubygems.org"
>  
> +git_source(:github) { |repo_name| "https://github.com/#{repo_name}" }

It was added by bundler, so I don't know :shrug: In our case, it's probably fine to remove it, since we're fetching the dependencies ourselves anyway, but it will most likely just be added back the next time `update.py` is run.
