From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro: add thepowdertoy core
Date: Tue, 20 Apr 2021 16:42:09 +0000
Message-ID: <119919.rc616859681@nixpkgs.nixlore.dev>
In-Reply-To: <119919.patch.4954e63a1759@nixpkgs.nixlore.dev>
References: <119919@nixpkgs.nixlore.dev> <119919.patch.4954e63a1759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119919#discussion_r616859681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
> @@ -1011,6 +1011,20 @@ in with lib.licenses;
> [...]
> +    core = "thepowdertoy";
> +    src = fetchRetro {
> +      repo = "ThePowderToy";
> +      rev = "0ff547e89ae9d6475b0226db76832daf03eec937";
> +      sha256 = "kDpmo/RPYRvROOX3AhsB5pIl0MfHbQmbyTMciLPDNew=";
> +    };
> +    description = "Port of The Powder Toy to libretro";
> +    license = gpl3;

gpl3Only or gpl3Plus?
