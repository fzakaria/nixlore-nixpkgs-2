From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: refactor tests
Date: Sat, 08 Jan 2022 03:34:35 +0000
Message-ID: <150498.rc780626637@nixpkgs.nixlore.dev>
In-Reply-To: <150498.rc768550483@nixpkgs.nixlore.dev>
References: <150498@nixpkgs.nixlore.dev> <150498.rc768550483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150498#discussion_r780626637
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman/base.nix b/nixos/tests/podman/base.nix
> @@ -0,0 +1,7 @@
> +{ system ? builtins.currentSystem, pkgs ? import ../../.. { inherit system; } }:
> +
> +{

Forgot to post a follow up comment:

Build and test does seem to be handled differently.

While it would be nice to have, with the rather glacial pace `ofborg` development, the possibility "fixing" it breaks other tests and the testing RFC that may necessitate changes anyway, I don't really see much point in continuing with this for now.
