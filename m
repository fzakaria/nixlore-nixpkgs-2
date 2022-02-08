From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioztat: init at 1.1.0
Date: Tue, 08 Feb 2022 21:39:48 +0000
Message-ID: <157344.rc802081429@nixpkgs.nixlore.dev>
In-Reply-To: <157344.patch.13f55bab1b1c@nixpkgs.nixlore.dev>
References: <157344@nixpkgs.nixlore.dev> <157344.patch.13f55bab1b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157344#discussion_r802081429
X-GitHub-Login: 0x4A6F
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

Maybe one of buildPython{Application,Package} is better suited.
