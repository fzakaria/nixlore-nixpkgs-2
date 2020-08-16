From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flam3: fix license (gpl3Only, not cc-by-nc-sa-20)
Date: Sun, 16 Aug 2020 10:50:16 +0000
Message-ID: <95572.rc471097359@nixpkgs.nixlore.dev>
In-Reply-To: <95572.patch.0fb618a733af@nixpkgs.nixlore.dev>
References: <95572@nixpkgs.nixlore.dev> <95572.patch.0fb618a733af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95572#discussion_r471097359
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/flam3/default.nix b/pkgs/tools/graphics/flam3/default.nix
> @@ -19,6 +19,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://flam3.com/";
>      maintainers = [ maintainers.nand0p ];
>      platforms = platforms.linux;
> -    license = licenses.cc-by-nc-sa-20;
> +    license = licenses.gpl3;

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
