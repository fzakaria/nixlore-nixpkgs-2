From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segyio: init at 1.9.9
Date: Fri, 29 Apr 2022 15:23:18 +0000
Message-ID: <170113.rc861909587@nixpkgs.nixlore.dev>
In-Reply-To: <170113.rc861903736@nixpkgs.nixlore.dev>
References: <170113@nixpkgs.nixlore.dev> <170113.rc861903736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170113#discussion_r861909587
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/segyio/default.nix b/pkgs/development/python-modules/segyio/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "segyio";
> +  version = "1.9.9";
> +
> +  patches = [
> +    (fetchpatch {
> +        url = "https://patch-diff.githubusercontent.com/raw/equinor/segyio/pull/531.patch";

Dooone @thiagokokada , thanks a lot for explaining.
