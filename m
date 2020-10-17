From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] portmod: init at 2.0_beta7
Date: Sat, 17 Oct 2020 15:01:24 +0000
Message-ID: <98093.rc506951653@nixpkgs.nixlore.dev>
In-Reply-To: <98093.patch.1c8204e0fa75@nixpkgs.nixlore.dev>
References: <98093@nixpkgs.nixlore.dev> <98093.patch.1c8204e0fa75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98093#discussion_r506951653
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-sat/default.nix b/pkgs/development/python-modules/python-sat/default.nix
> @@ -0,0 +1,24 @@
> +{ buildPythonPackage, fetchFromGitHub, lib, six, pypblib, pytestCheckHook }:
> +
> +buildPythonPackage rec {
> +	pname = "python-sat";

Do you differentiate between spaces and tabs in your text editor?
