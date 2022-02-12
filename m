From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioztat: init at 1.1.0
Date: Sat, 12 Feb 2022 04:45:53 +0000
Message-ID: <157344.rc805117672@nixpkgs.nixlore.dev>
In-Reply-To: <157344.rc802081429@nixpkgs.nixlore.dev>
References: <157344@nixpkgs.nixlore.dev> <157344.rc802081429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157344#discussion_r805117672
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ioztat/default.nix b/pkgs/tools/filesystems/ioztat/default.nix
> @@ -0,0 +1,55 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, installShellFiles
> +, python3
> +}:
> +
> +stdenv.mkDerivation rec {

ioztat is not set up like a normal Python application. There's no setup.py or requirements, it's just a script with a python shebang.
