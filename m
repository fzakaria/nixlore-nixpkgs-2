From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nqc: init at 3.1.r6
Date: Sat, 15 Oct 2022 11:09:02 +0000
Message-ID: <196026.rc996291046@nixpkgs.nixlore.dev>
In-Reply-To: <196026.patch.adc5c77dc999@nixpkgs.nixlore.dev>
References: <196026@nixpkgs.nixlore.dev> <196026.patch.adc5c77dc999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196026#discussion_r996291046
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/nqc/default.nix b/pkgs/development/compilers/nqc/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "nqc";
> +  version = "3.1.r6";
> +
> +  src = fetchurl {
> +    url    = "https://bricxcc.sourceforge.net/nqc/release/nqc-${version}.tgz";

```suggestion
    url = "https://bricxcc.sourceforge.net/nqc/release/nqc-${version}.tgz";
```
