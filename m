From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uarray: 0.6.0 -> 0.8.2
Date: Fri, 05 Feb 2021 00:13:05 +0000
Message-ID: <111927.rc570632878@nixpkgs.nixlore.dev>
In-Reply-To: <111927.rc570632461@nixpkgs.nixlore.dev>
References: <111927@nixpkgs.nixlore.dev> <111927.rc570632461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111927#discussion_r570632878
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uarray/default.nix b/pkgs/development/python-modules/uarray/default.nix
> @@ -1,33 +1,43 @@
> [...]
> -, pytest
> -, pytestcov
> -, numba
> -, nbval
> -, python
> -, isPy37
> +, pytestCheckHook
> +, pytestcovq

yeah, i just saw the failed ofborg because of my typo
