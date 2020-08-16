From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flam3: fix license (gpl3Only, not cc-by-nc-sa-20)
Date: Sun, 16 Aug 2020 12:53:54 +0000
Message-ID: <95572.rc471109717@nixpkgs.nixlore.dev>
In-Reply-To: <95572.rc471103875@nixpkgs.nixlore.dev>
References: <95572@nixpkgs.nixlore.dev> <95572.rc471103875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95572#discussion_r471109717
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/flam3/default.nix b/pkgs/tools/graphics/flam3/default.nix
> @@ -19,6 +19,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://flam3.com/";
>      maintainers = [ maintainers.nand0p ];
>      platforms = platforms.linux;
> -    license = licenses.cc-by-nc-sa-20;
> +    license = licenses.gpl3Only;

Good idea, https://github.com/scottdraves/flam3/pull/32
