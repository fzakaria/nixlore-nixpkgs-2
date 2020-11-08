From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libexif: apply patches for CVE-2020-0196, CVE-2020-0452
Date: Sun, 08 Nov 2020 18:29:18 +0000
Message-ID: <103144.rc519460441@nixpkgs.nixlore.dev>
In-Reply-To: <103144.rc519457198@nixpkgs.nixlore.dev>
References: <103144@nixpkgs.nixlore.dev> <103144.rc519457198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103144#discussion_r519460441
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libexif/default.nix b/pkgs/development/libraries/libexif/default.nix
> @@ -11,6 +11,20 @@ stdenv.mkDerivation rec {
>      sha256 = "0mzndakdi816zcs13z7yzp7hj031p2dcyfq2p391r63d9z21jmy1";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "CVE-2020-0198.patch";
> +      url = "https://github.com/libexif/libexif/commit/ce03ad7ef4e8aeefce79192bf5b6f69fae396f0c.patch";
> +      sha256 = "0cy3kspggysmj7y15m2klsbq7zw3ir3bb1sw6bv4prnx2c5mb667";

Must be caching. *sigh*

Will fix after <s>dinner</s> asap.
