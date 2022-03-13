From: "steinybot" <steinybot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Google-Chrome: Add macOS versions
Date: Sun, 13 Mar 2022 22:42:11 +0000
Message-ID: <162436.rc825514694@nixpkgs.nixlore.dev>
In-Reply-To: <162436.rc825434486@nixpkgs.nixlore.dev>
References: <162436@nixpkgs.nixlore.dev> <162436.rc825434486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162436#discussion_r825514694
X-GitHub-Login: steinybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/update.py b/pkgs/applications/networking/browsers/chromium/update.py
> @@ -1,13 +1,16 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i python -p python3 nix nix-prefetch-git
> +#! nix-shell -i python -p python3 nix nix-prefetch-git undmg

This depends on whether there is a version specific URL. It's extracted now to check that the version is what is expected.
