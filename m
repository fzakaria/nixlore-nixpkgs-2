From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libimobiledevice and friends: upgrade and cleanup
Date: Fri, 03 Jun 2022 15:50:12 +0000
Message-ID: <174072.rc889069719@nixpkgs.nixlore.dev>
In-Reply-To: <174072.rc889033878@nixpkgs.nixlore.dev>
References: <174072@nixpkgs.nixlore.dev> <174072.rc889033878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174072#discussion_r889069719
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libplist/default.nix b/pkgs/development/libraries/libplist/default.nix
> @@ -1,34 +1,46 @@
> [...]
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, autoreconfHook
> +, pkg-config
> +
> +, enablePython ? false
> +, python3

No, this package isn't referenced by anything in pythonPackages.
