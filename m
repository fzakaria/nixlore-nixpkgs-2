From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.markdown-it-py: 0.6.2 -> 1.0.0; python3Packages.jupytext: 1.11.0 -> 1.11.2
Date: Fri, 07 May 2021 18:21:48 +0000
Message-ID: <121648.rc628419605@nixpkgs.nixlore.dev>
In-Reply-To: <121648.rc625535856@nixpkgs.nixlore.dev>
References: <121648@nixpkgs.nixlore.dev> <121648.rc625535856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121648#discussion_r628419605
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linkify-it-py/default.nix b/pkgs/development/python-modules/linkify-it-py/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, coverage
> +, pytest-cov
> +, uc-micro-py
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "linkify-it-py";
> +  version = "1.0.1";

I think this is more aligned with what upstream intended. And it's a better experience for people to get the disabled error, than a failing build
