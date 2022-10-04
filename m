From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Run `nixosTests` on darwin
Date: Tue, 04 Oct 2022 19:49:47 +0000
Message-ID: <193336.rc987271835@nixpkgs.nixlore.dev>
In-Reply-To: <193336.patch.e39a5efc4504@nixpkgs.nixlore.dev>
References: <193336@nixpkgs.nixlore.dev> <193336.patch.e39a5efc4504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193336#discussion_r987271835
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -1,6 +1,13 @@
> -{ config, hostPkgs, lib, ... }:
> +{ config, hostPkgs, pkgs, lib, ... }:

`pkgs` doesn't seem to be used anywhere
