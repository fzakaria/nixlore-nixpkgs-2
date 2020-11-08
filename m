From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.emv: init at 1.0.11
Date: Sun, 08 Nov 2020 01:12:06 +0000
Message-ID: <102846.rc519241590@nixpkgs.nixlore.dev>
In-Reply-To: <102846.rc519206046@nixpkgs.nixlore.dev>
References: <102846@nixpkgs.nixlore.dev> <102846.rc519206046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102846#discussion_r519241590
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emv/default.nix b/pkgs/development/python-modules/emv/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, buildPythonPackage, fetchFromGitHub
> +, click, enum-compat, pyscard, pycountry, terminaltables
> +, pytestCheckHook, unittest2

Dropped now this is updated to 1.0.11 (note: you were looking at master, which was quite a bit after the 1.0.9 release I'd initially packaged)
