From: "ngiger" <ngiger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Sun, 28 Feb 2021 19:31:00 +0000
Message-ID: <113317.rc584348356@nixpkgs.nixlore.dev>
In-Reply-To: <113317.rc579150704@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev> <113317.rc579150704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#discussion_r584348356
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/postrunner/Gemfile b/pkgs/applications/misc/postrunner/Gemfile
> @@ -0,0 +1,2 @@
> +source 'https://rubygems.org'
> +gem 'postrunner'

I pinned the version there. But I think this violates an assumption of the bundler-update-script (see pkgs/development/ruby-modules/bundler-update-script/default.nix).
But  bundler-update-script is not documented and I am still a novice NixOS user.
I would appreciate if @nicknovitski could answer this question.
I would suggest to add
in https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/ruby.section.md#packaging-executables-that-require-wrapping 
a few lines to mention the purpose of bundler-update-script and when it is called. Probably somewhere via another script at a given point for each NixOS release.
