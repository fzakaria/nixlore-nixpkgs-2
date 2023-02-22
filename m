From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.radian: init at 0.6.4 and provide radianWrapper
Date: Wed, 22 Feb 2023 03:23:26 +0000
Message-ID: <217517.rc1113786953@nixpkgs.nixlore.dev>
In-Reply-To: <217517.patch.0f1483d1a261@nixpkgs.nixlore.dev>
References: <217517@nixpkgs.nixlore.dev> <217517.patch.0f1483d1a261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217517#discussion_r1113786953
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lineedit/default.nix b/pkgs/development/python-modules/lineedit/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, pygments, six, wcwidth
> +, pytestCheckHook, pyte, ptyprocess, pexpect }:

one per line is preferred
