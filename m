From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroarch: add with{Assets,CoreInfo} options, libretro: unstable-2022-11-21 -> unstable-2022-12-20
Date: Sun, 18 Dec 2022 15:38:57 +0000
Message-ID: <206707.rc1051622988@nixpkgs.nixlore.dev>
In-Reply-To: <206707.patch.cb93ebaeec23@nixpkgs.nixlore.dev>
References: <206707@nixpkgs.nixlore.dev> <206707.patch.cb93ebaeec23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206707#discussion_r1051622988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/retroarch-assets.nix b/pkgs/applications/emulators/retroarch/retroarch-assets.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "retroarch-assets";
> +  version = "unstable-2022-10-24";
> +
> +  src = fetchFromGitHub {
> +    owner = "libretro";
> +    repo = "retroarch-assets";
> +    hash = "sha256-j1npVKEknq7hpFr/XfST2GNHI5KnEYjZAM0dw4tMsYk=";
> +    rev = "4ec80faf1b5439d1654f407805bb66141b880826";

```suggestion
    rev = "4ec80faf1b5439d1654f407805bb66141b880826";
    hash = "sha256-j1npVKEknq7hpFr/XfST2GNHI5KnEYjZAM0dw4tMsYk=";
```
