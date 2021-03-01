From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Mon, 01 Mar 2021 19:50:52 +0000
Message-ID: <113317.rc585004258@nixpkgs.nixlore.dev>
In-Reply-To: <113317.rc579150704@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev> <113317.rc579150704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#discussion_r585004258
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/postrunner/Gemfile b/pkgs/applications/misc/postrunner/Gemfile
> @@ -0,0 +1,2 @@
> +source 'https://rubygems.org'
> +gem 'postrunner'

I wrote it to follow the convention that I saw in other packages and the manual (including in that linked section), where no version specification is added to the Gemfile, since committing the lockfile pins the version anyway.
