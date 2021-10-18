From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] runescape: init at 2.2.9
Date: Mon, 18 Oct 2021 14:00:19 +0000
Message-ID: <139193.rc730952508@nixpkgs.nixlore.dev>
In-Reply-To: <139193.patch.e2ff807c6079@nixpkgs.nixlore.dev>
References: <139193@nixpkgs.nixlore.dev> <139193.patch.e2ff807c6079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139193#discussion_r730952508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/runescape-launcher/default.nix b/pkgs/games/runescape-launcher/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +, libpulseaudio
> +, SDL2, xorg_sys_opengl, libGL
> +}:
> +let
> +
> +  runescape = stdenv.mkDerivation rec {
> +    version = "2.2.9";
> +    pname = "runescape-launcher";

```suggestion
    pname = "runescape-launcher";
    version = "2.2.9";
```
