From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 9.0.0 -> 10.0.1
Date: Tue, 01 Nov 2022 16:09:16 +0000
Message-ID: <198805.rc1010616072@nixpkgs.nixlore.dev>
In-Reply-To: <198805.rc1010066971@nixpkgs.nixlore.dev>
References: <198805@nixpkgs.nixlore.dev> <198805.rc1010066971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198805#discussion_r1010616072
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -65,10 +65,23 @@ buildPythonPackage rec {
> [...]
> +  PYARROW_CMAKE_OPTIONS =
> +    let
> +      components = [
> +        "Arrow"
> +        "ArrowDataset"
> +        "ArrowFlight"
> +        "Parquet"
> +        "Plasma"

For those curious about the deprecation, here is a link https://lists.apache.org/thread/nw232k2lzmg9kcl8ts475m9ybl34j81p
