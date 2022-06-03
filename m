From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libimobiledevice and friends: upgrade and cleanup
Date: Fri, 03 Jun 2022 15:08:24 +0000
Message-ID: <174072.rc889033878@nixpkgs.nixlore.dev>
In-Reply-To: <174072.patch.742dc5ea13c3@nixpkgs.nixlore.dev>
References: <174072@nixpkgs.nixlore.dev> <174072.patch.742dc5ea13c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174072#discussion_r889033878
X-GitHub-Login: SuperSandro2000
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

Is that included in pythonPackages? If so we must stick to python.
