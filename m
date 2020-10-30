From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.numdifftools: init at 0.9.39
Date: Fri, 30 Oct 2020 14:03:35 +0000
Message-ID: <102151.rc515121081@nixpkgs.nixlore.dev>
In-Reply-To: <102151.patch.4d2fc9ce4052@nixpkgs.nixlore.dev>
References: <102151@nixpkgs.nixlore.dev> <102151.patch.4d2fc9ce4052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102151#discussion_r515121081
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numdifftools/default.nix b/pkgs/development/python-modules/numdifftools/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, algopy
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "numdifftools";
> +  version = "0.9.39";
> +
> +  src = fetchFromGitHub {

`fetchPyPi` is also an option here.
