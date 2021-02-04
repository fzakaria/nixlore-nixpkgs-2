From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-httpserver: 0.3.6 -> 0.3.7
Date: Thu, 04 Feb 2021 22:37:06 +0000
Message-ID: <111966.rc570591899@nixpkgs.nixlore.dev>
In-Reply-To: <111966.patch.cd9e9ea67d04@nixpkgs.nixlore.dev>
References: <111966@nixpkgs.nixlore.dev> <111966.patch.cd9e9ea67d04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111966#discussion_r570591899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-httpserver/default.nix b/pkgs/development/python-modules/pytest-httpserver/default.nix
> @@ -11,22 +11,14 @@
> [...]
>      pname = "pytest_httpserver";
>      inherit version;
> -    sha256 = "1wdhbzv6x2v4qsqwgsc5660c4lxplh9b61vfj1zqhbhs36y96vl9";
> +    sha256 = "sha256-YgTcrUlwh2jz0tJdMUgjm8RcqrtpJ/oUQm3SnxUc5Z4=";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove fetchpatch from inputs.
