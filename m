From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python3-gnutls: init at 3.1.9
Date: Tue, 21 Sep 2021 18:10:21 +0000
Message-ID: <138707.rc713296084@nixpkgs.nixlore.dev>
In-Reply-To: <138707.patch.d492860ff73c@nixpkgs.nixlore.dev>
References: <138707@nixpkgs.nixlore.dev> <138707.patch.d492860ff73c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138707#discussion_r713296084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python3-gnutls/default.nix b/pkgs/development/python-modules/python3-gnutls/default.nix
> @@ -0,0 +1,52 @@
> +{ lib, fetchFromGitHub, substituteAll, buildPythonPackage, isPy3k, gnutls
> +, twisted, pyopenssl, service-identity }:
> +
> +buildPythonPackage rec {
> +  pname = "python3-gnutls";
> +  version = "3.1.9";
> +
> +  disabled = !isPy3k;

Please use pythonOlder instead.
