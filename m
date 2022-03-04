From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kitty: 0.24.2 -> 0.24.4
Date: Fri, 04 Mar 2022 11:18:11 +0000
Message-ID: <162215.rc819485383@nixpkgs.nixlore.dev>
In-Reply-To: <162215.patch.b5545af4c9eb@nixpkgs.nixlore.dev>
References: <162215@nixpkgs.nixlore.dev> <162215.patch.b5545af4c9eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162215#discussion_r819485383
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -18,19 +18,23 @@
>    libpng,
>    python3,
>    zlib,
> +  bashInteractive,
> +  zsh,
> +  fish,
> +  fetchpatch,

```suggestion
, bashInteractive
, zsh
, fish
, fetchpatch
```
