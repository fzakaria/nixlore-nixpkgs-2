From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pytapo: 2.9.2 -> 3.1.6
Date: Fri, 24 Feb 2023 15:36:40 +0000
Message-ID: <217847.rc1117198857@nixpkgs.nixlore.dev>
In-Reply-To: <217847.patch.c5d30c172291@nixpkgs.nixlore.dev>
References: <217847@nixpkgs.nixlore.dev> <217847.patch.c5d30c172291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217847#discussion_r1117198857
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rtp/default.nix b/pkgs/development/python-modules/rtp/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    unittestCheckHook
> +  ];
> +
> +  unittestFlagsArray = [ "-s" "tests" "-v" ];
> +
> +  propagatedBuildInputs = [
> +    six
> +    flask

Are these two used at all?
Maybe we should file an upstream PR removing all three from `install_requires `.
