From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] czkawka: 3.2.0 -> 3.3.0
Date: Sat, 20 Nov 2021 14:56:42 +0000
Message-ID: <146757.rc753682691@nixpkgs.nixlore.dev>
In-Reply-To: <146757.patch.cf4d43c1c556@nixpkgs.nixlore.dev>
References: <146757@nixpkgs.nixlore.dev> <146757.patch.cf4d43c1c556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146757#discussion_r753682691
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/czkawka/default.nix b/pkgs/tools/misc/czkawka/default.nix
> @@ -36,10 +36,20 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  '';
> +
>    meta = with lib; {
>      description = "A simple, fast and easy to use app to remove unnecessary files from your computer";
>      homepage = "https://github.com/qarmin/czkawka";
>      license = with licenses; [ mit ];
> -    maintainers = with maintainers; [ yanganto ];
> +    maintainers = with maintainers; [ yanganto _0x4A6F ];

@yanganto Would you be ok with sharing maintainership with @0x4A6F?
