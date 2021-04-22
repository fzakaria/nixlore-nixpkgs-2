From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pycocotools: init at 2.0.2; python3Packages.seqeval: init at 1.2.2
Date: Thu, 22 Apr 2021 23:11:05 +0000
Message-ID: <120276.rc618809183@nixpkgs.nixlore.dev>
In-Reply-To: <120276.rc618807421@nixpkgs.nixlore.dev>
References: <120276@nixpkgs.nixlore.dev> <120276.rc618807421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120276#discussion_r618809183
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seqeval/default.nix b/pkgs/development/python-modules/seqeval/default.nix
> @@ -0,0 +1,52 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, setuptools_scm

Yup, substituted the scm version stuff.
