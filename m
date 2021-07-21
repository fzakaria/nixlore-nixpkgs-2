From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Cleanup compression
Date: Wed, 21 Jul 2021 23:08:17 +0000
Message-ID: <130928.rc674402053@nixpkgs.nixlore.dev>
In-Reply-To: <130928.rc674397930@nixpkgs.nixlore.dev>
References: <130928@nixpkgs.nixlore.dev> <130928.rc674397930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130928#discussion_r674402053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lzop/default.nix b/pkgs/tools/compression/lzop/default.nix
> @@ -12,6 +14,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      homepage = "http://www.lzop.org";
>      description = "Fast file compressor";
> +    maintainers = with maintainers; [ ];

so that people will visually see that someone should care for the package. If it is absent it can be easily overlooked.
