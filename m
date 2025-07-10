From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 11.0.0 -> 12.0.0
Date: Thu, 10 Jul 2025 14:24:27 +0000
Message-ID: <229356.rc2197887941@nixpkgs.nixlore.dev>
In-Reply-To: <229356.rc2197513606@nixpkgs.nixlore.dev>
References: <229356@nixpkgs.nixlore.dev> <229356.rc2197513606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229356#discussion_r2197887941
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -106,6 +97,9 @@ buildPythonPackage rec {
>    '';
>  
>    pytestFlagsArray = [
> +    # A couple of tests are missing fixture imports, luckily pytest offers a
> +    # clean solution.
> +    "--fixtures pyarrow/tests/conftest.py"

Please open a PR in case this is urgent for you. Otherwise I would fix it with the next version bump.
