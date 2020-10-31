From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.numdifftools: init at 0.9.39
Date: Sat, 31 Oct 2020 18:00:16 +0000
Message-ID: <102151.rc515522507@nixpkgs.nixlore.dev>
In-Reply-To: <102151.rc515117626@nixpkgs.nixlore.dev>
References: <102151@nixpkgs.nixlore.dev> <102151.rc515117626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102151#discussion_r515522507
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/algopy/default.nix b/pkgs/development/python-modules/algopy/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +, scipy
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "algopy";
> +  version = "0.5.7";
> +
> +  src = fetchurl {

The main advantage of `fetchPypi` is that it's a bit more convenient and has support for using mirrors if the main server is down.
