From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Fri, 06 Oct 2023 10:04:35 +0000
Message-ID: <225904.rc1348513574@nixpkgs.nixlore.dev>
In-Reply-To: <225904.rc1348103234@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev> <225904.rc1348103234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#discussion_r1348513574
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xtensor-python/default.nix b/pkgs/development/python-modules/xtensor-python/default.nix
> @@ -8,33 +9,40 @@
> [...]
> -
> -  dontUseSetuptoolsBuild = true;
> -  dontUsePipInstall = true;
> -  dontUseSetuptoolsCheck = true;
> -
> +  nativeBuildInputs = [
> +    cmake
> +    pybind11

> Doesn't this belong in `buildInputs`?

I agree!
