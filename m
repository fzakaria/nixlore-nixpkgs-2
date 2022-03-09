From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] puddletag: 2.0.1 -> 2.1.1
Date: Wed, 09 Mar 2022 01:43:35 +0000
Message-ID: <163331.rc822219515@nixpkgs.nixlore.dev>
In-Reply-To: <163331.patch.5fdbd4f30ab4@nixpkgs.nixlore.dev>
References: <163331@nixpkgs.nixlore.dev> <163331.patch.5fdbd4f30ab4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163331#discussion_r822219515
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromaprint/default.nix b/pkgs/development/python-modules/chromaprint/default.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, fetchFromGitHub
> +, python3
> +}:
> +
> +let
> +  pname = "chromaprint";

you can move pname and version into the buildPythonPackage call as it's being called with a recursive set anyway.
