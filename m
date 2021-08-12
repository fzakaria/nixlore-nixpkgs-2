From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.chess: init at 1.6.1
Date: Thu, 12 Aug 2021 21:14:16 +0000
Message-ID: <133578.rc688089302@nixpkgs.nixlore.dev>
In-Reply-To: <133578.rc687491559@nixpkgs.nixlore.dev>
References: <133578@nixpkgs.nixlore.dev> <133578.rc687491559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133578#discussion_r688089302
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-chess/default.nix b/pkgs/development/python-modules/python-chess/default.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, buildPythonPackage
> +, fetchPypi
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "python-chess";

I had it originally as "chess", but then I got confused because in the webpage and the readme it is named "python-chess". I moved it to just "chess" then.
