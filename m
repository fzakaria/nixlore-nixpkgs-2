From: "arthus701" <arthus701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.numdifftools: init at 0.9.39
Date: Fri, 30 Oct 2020 14:54:51 +0000
Message-ID: <102151.rc515158631@nixpkgs.nixlore.dev>
In-Reply-To: <102151.rc515117626@nixpkgs.nixlore.dev>
References: <102151@nixpkgs.nixlore.dev> <102151.rc515117626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102151#discussion_r515158631
X-GitHub-Login: arthus701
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

In both cases I figured it'd be better to be closer to the original code base, instead of having another instance in between. If this is preferred I can of course use `fetchPypi` instead.

I'm rather new to pull requests. ~~Will the changes be applied if I force push to my fork?~~
