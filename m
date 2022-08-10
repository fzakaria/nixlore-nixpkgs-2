From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/amd.sev: init
Date: Wed, 10 Aug 2022 22:30:32 +0000
Message-ID: <181079.rc942958349@nixpkgs.nixlore.dev>
In-Reply-To: <181079.rc929175332@nixpkgs.nixlore.dev>
References: <181079@nixpkgs.nixlore.dev> <181079.rc929175332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181079#discussion_r942958349
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/cpu/amd-sev.nix b/nixos/modules/hardware/cpu/amd-sev.nix
> @@ -0,0 +1,51 @@
> +{ config, lib, ... }:
> +with lib;
> +let
> +  cfg = config.hardware.cpu.amd.sev;
> +  defaultGroup = "sev";

Aha, makes sense. Let's try with a separate user.
