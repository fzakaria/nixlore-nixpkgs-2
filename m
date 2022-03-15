From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos: systemd: split module up into multiple files
Date: Tue, 15 Mar 2022 21:21:38 +0000
Message-ID: <164016.rc827426376@nixpkgs.nixlore.dev>
In-Reply-To: <164016@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016#discussion_r827426376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-journald.nix b/nixos/modules/system/boot/systemd-journald.nix
> @@ -0,0 +1,143 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  ...
> +}:

```suggestion
{ config, lib, pkgs, ... }:

```
I would suggest to keep the style of the formatting like it was before. This is also nixpkgs-fmt conform. win win.
