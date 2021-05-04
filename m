From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.markdown-it-py: 0.6.2 -> 1.0.0; python3Packages.jupytext: 1.11.0 -> 1.11.2
Date: Tue, 04 May 2021 13:55:48 +0000
Message-ID: <121648.rc625803278@nixpkgs.nixlore.dev>
In-Reply-To: <121648.rc625535856@nixpkgs.nixlore.dev>
References: <121648@nixpkgs.nixlore.dev> <121648.rc625535856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121648#discussion_r625803278
X-GitHub-Login: AluisioASG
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

Given that we dropped Python < 3.6 a while ago, does it make sense to use that instead of e.g. `isPy27`? (I don't pay attention to `python2Packages` so I don't know what's current practice.)
