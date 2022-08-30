From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmm: init at 7.7.0
Date: Tue, 30 Aug 2022 19:14:24 +0000
Message-ID: <188970.rc958842818@nixpkgs.nixlore.dev>
In-Reply-To: <188970.r1090828830@nixpkgs.nixlore.dev>
References: <188970@nixpkgs.nixlore.dev> <188970.r1090828830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188970#discussion_r958842818
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openmm/default.nix b/pkgs/development/python-modules/openmm/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  dontUseSetuptoolsBuild = true;
> +  dontUsePipInstall = true;
> +  dontUseSetuptoolsCheck = true;
> +
> +  cmakeFlags = [
> +    "-DCMAKE_C_COMPILER=${clang}/bin/clang"
> +    "-DCMAKE_CXX_COMPILER=${clang}/bin/clang++"

Is there are a reason to use clang?
