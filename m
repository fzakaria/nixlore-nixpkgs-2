From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: refactor tests
Date: Tue, 14 Dec 2021 12:14:10 +0000
Message-ID: <150498.rc768604961@nixpkgs.nixlore.dev>
In-Reply-To: <150498.rc768550483@nixpkgs.nixlore.dev>
References: <150498@nixpkgs.nixlore.dev> <150498.rc768550483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150498#discussion_r768604961
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman/base.nix b/nixos/tests/podman/base.nix
> @@ -0,0 +1,7 @@
> +{ system ? builtins.currentSystem, pkgs ? import ../../.. { inherit system; } }:
> +
> +{

Seems it half works, `ofborg` must handle build and test differently.

I'll dig around in the code tomorrow.
