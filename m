From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains.jdk-bin: init at 1751.21
Date: Mon, 03 Jan 2022 07:07:27 +0000
Message-ID: <152723.rc777316790@nixpkgs.nixlore.dev>
In-Reply-To: <152723.patch.b701063283e5@nixpkgs.nixlore.dev>
References: <152723@nixpkgs.nixlore.dev> <152723.patch.b701063283e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152723#discussion_r777316790
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/prebuild.nix b/pkgs/development/compilers/jetbrains-jdk/prebuild.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "jetbrains-jdk";
> +  version = "1751.21";
> +  darwinVersion = if stdenv.isAarch64 then "11_0_13-osx-aarch64-b${version}" else "11_0_13-osx-x64-b${version}";
> +  src = fetchurl {
> +    url = "https://cache-redirector.jetbrains.com/intellij-jbr/jbrsdk-${darwinVersion}.tar.gz";
> +    sha256 = if stdenv.isAarch64 then "65807ed92397cd92e1381c49039af443d713874e1ec8efd6e92e370514e56861" else "654dd3126e67de8605a7cd94a3ebc713365cc1d63ab6156dd65f0249b064e37a";
> +  };
> +  patches = [];

```suggestion
```
