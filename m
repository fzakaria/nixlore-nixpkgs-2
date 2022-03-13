From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Google-Chrome: Add macOS versions
Date: Sun, 13 Mar 2022 11:36:46 +0000
Message-ID: <162436.rc825434486@nixpkgs.nixlore.dev>
In-Reply-To: <162436.patch.f03fed189f40@nixpkgs.nixlore.dev>
References: <162436@nixpkgs.nixlore.dev> <162436.patch.f03fed189f40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162436#discussion_r825434486
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/update.py b/pkgs/applications/networking/browsers/chromium/update.py
> @@ -1,13 +1,16 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i python -p python3 nix nix-prefetch-git
> +#! nix-shell -i python -p python3 nix nix-prefetch-git undmg

Do we really need to extract files / unpack the source?
