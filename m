From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xivlauncher: 1.0.2 -> 1.0.3
Date: Sat, 14 Jan 2023 20:17:49 +0000
Message-ID: <210737.rc1070403707@nixpkgs.nixlore.dev>
In-Reply-To: <210737.rc1070390970@nixpkgs.nixlore.dev>
References: <210737@nixpkgs.nixlore.dev> <210737.rc1070390970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210737#discussion_r1070403707
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/xivlauncher/default.nix b/pkgs/games/xivlauncher/default.nix
> @@ -13,7 +13,7 @@ in
>        owner = "goatcorp";
>        repo = "XIVLauncher.Core";
>        inherit rev;
> -      sha256 = "DlSMxIbgzL5cy+A5nm7ZaA2A0TdINtq2GHW27uxORKI=";
> +      sha256 = "aQVfW6Ef8X6L6hBEOCY/Py5tEyorXqtOO3v70mD7efA=";

("nix-prefetch-github prints the bare base64 hash" is why it was like that originally, fwiw. maybe i'll try and get a PR upstream to either make the hash used configurable or to just include the `sha256-` prefix by default)
