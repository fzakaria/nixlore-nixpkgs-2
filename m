From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freedv: 1.8.3.1 -> 1.8.4
Date: Tue, 01 Nov 2022 00:52:21 +0000
Message-ID: <198852.rc1009984272@nixpkgs.nixlore.dev>
In-Reply-To: <198852.rc1009973002@nixpkgs.nixlore.dev>
References: <198852@nixpkgs.nixlore.dev> <198852.rc1009973002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198852#discussion_r1009984272
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lpcnetfreedv/default.nix b/pkgs/development/libraries/lpcnetfreedv/default.nix
> @@ -1,30 +1,19 @@
> [...]
> -    url = "http://rowetel.com/downloads/deep/lpcnet_${dataVersion}.tgz";
> -    sha256 = "1j1695hm2pg6ri611f9kr3spm4yxvpikws55z9zxizai8y94152h";
> -  };
> -in stdenv.mkDerivation rec {
> +stdenv.mkDerivation rec {
>    pname = "lpcnetfreedv";
> -  version = "unstable-2021-06-29";
> +  version = "0.3";

Done. Thanks!
