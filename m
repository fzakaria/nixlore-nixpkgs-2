From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aqualogic: init at 2.3
Date: Sun, 14 Feb 2021 08:35:22 +0000
Message-ID: <113000.rc575774148@nixpkgs.nixlore.dev>
In-Reply-To: <113000.rc575695226@nixpkgs.nixlore.dev>
References: <113000@nixpkgs.nixlore.dev> <113000.rc575695226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113000#discussion_r575774148
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aqualogic/default.nix b/pkgs/development/python-modules/aqualogic/default.nix
> @@ -0,0 +1,32 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, pyserial
> +, pytestCheckHook
> +, pythonOlder

Indeed, that's not needed, thanks. Removed.
