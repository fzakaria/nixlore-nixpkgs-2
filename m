From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pystardict: init at 0.8
Date: Fri, 07 Jul 2023 15:48:55 +0000
Message-ID: <241711.rc1256038001@nixpkgs.nixlore.dev>
In-Reply-To: <241711.rc1255678785@nixpkgs.nixlore.dev>
References: <241711@nixpkgs.nixlore.dev> <241711.rc1255678785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241711#discussion_r1256038001
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pystardict/default.nix b/pkgs/development/python-modules/pystardict/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "pystardict";
> +  version = "0.8";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "lig";
> +    repo = pname;

Updated. I have a couple other ones that use pname in the repo, should I got back and fix those?
