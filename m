From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireworld: init at unstable-2023-05-09
Date: Wed, 10 May 2023 16:49:40 +0000
Message-ID: <230963.rc1190173213@nixpkgs.nixlore.dev>
In-Reply-To: <230963.patch.34e04da7c2ee@nixpkgs.nixlore.dev>
References: <230963@nixpkgs.nixlore.dev> <230963.patch.34e04da7c2ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230963#discussion_r1190173213
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/wireworld/default.nix b/pkgs/games/wireworld/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +, love
> +, makeWrapper
> +, makeDesktopItem
> +, copyDesktopItems
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "Wireworld";

```suggestion
  pname = "wireworld";
```
I'm not sure about this but I haven't seen any package names with uppercase letters. Maybe we should normalize it here
