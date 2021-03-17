From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] juniper: init at 2.3.0
Date: Wed, 17 Mar 2021 08:08:02 +0000
Message-ID: <116576.rc595790261@nixpkgs.nixlore.dev>
In-Reply-To: <116576.patch.ddb3399c3ab9@nixpkgs.nixlore.dev>
References: <116576@nixpkgs.nixlore.dev> <116576.patch.ddb3399c3ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116576#discussion_r595790261
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/juniper/default.nix b/pkgs/development/compilers/juniper/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, stdenv, writeTextFile, fetchzip, mono }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "juniper";
> +  version = "2.3.0";
> +
> +  src = fetchzip {
> +    url = "http://www.juniper-lang.org/installers/Juniper-2.3.0.zip";

```suggestion
    url = "http://www.juniper-lang.org/installers/Juniper-${version}.zip";
```
