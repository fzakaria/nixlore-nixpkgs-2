From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.perfplot: Unbreak package
Date: Mon, 15 Aug 2022 19:51:37 +0000
Message-ID: <186765.rc946074056@nixpkgs.nixlore.dev>
In-Reply-To: <186765.patch.53f26118bad7@nixpkgs.nixlore.dev>
References: <186765@nixpkgs.nixlore.dev> <186765.patch.53f26118bad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186765#discussion_r946074056
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kgt/default.nix b/pkgs/development/python-modules/kgt/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "kgt";
> +  version = "0.4.7";
> +  format = "wheel";
> +
> +  src = fetchurl {
> +    url = "https://files.pythonhosted.org/packages/c0/c5/23431d9198ff90ae8b57b84c4e12568fef5007fd614f8550529f609d8f10/kgt-0.4.7-py3-none-any.whl";

Isn't it possible to use something like fetchPyPi here?
