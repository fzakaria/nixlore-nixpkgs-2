From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcpj315w{lpr, -cupswrapper}: init at 1.1.3
Date: Sat, 03 Dec 2022 08:55:06 +0000
Message-ID: <162871.rc1038751669@nixpkgs.nixlore.dev>
In-Reply-To: <162871.patch.bf93d98e9e94@nixpkgs.nixlore.dev>
References: <162871@nixpkgs.nixlore.dev> <162871.patch.bf93d98e9e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162871#discussion_r1038751669
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/brother/dcpj315w/default.nix b/pkgs/misc/cups/drivers/brother/dcpj315w/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +  cupswrapper = stdenv.mkDerivation {
> +    pname = "${model}-cupswrapper";
> +    inherit version;
> +
> +    src = fetchurl {
> +      url = "https://download.brother.com/welcome/dlf005593/dcpj315wcupswrapper-${version}-1.i386.deb";
> +      sha256 = "0xvcav8wzairdd35cw9wn0mcji9lzq8aqp6pfddizjcnnfnzwxxk";

nit
```suggestion
      hash = "sha256-s3f+rbOWyR9bc9dcrBD+NEXJKrA8cVZGazmqz9FWbHc=";
```
