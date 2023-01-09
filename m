From: "fee1-dead" <fee1-dead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sharing: init at 1.2.2
Date: Mon, 09 Jan 2023 00:16:30 +0000
Message-ID: <209632.rc1064226113@nixpkgs.nixlore.dev>
In-Reply-To: <209632.patch.ef48eb2dd065@nixpkgs.nixlore.dev>
References: <209632@nixpkgs.nixlore.dev> <209632.patch.ef48eb2dd065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209632#discussion_r1064226113
X-GitHub-Login: fee1-dead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sharing.nix b/nixos/modules/programs/sharing.nix
> @@ -0,0 +1,19 @@
> +{ config, pkgs, lib, ... }:
> +with lib;
> +{
> +  options.programs.sharing = {
> +    enable = mkEnableOption (lib.mdDoc ''
> +      sharing.
> +
> +      Note that it will open the TCP 7478 as they are needed for it to function properly.

```suggestion
      Whether to enable sharing, a CLI tool for sharing files.

      This opens the 7478 port for TCP in the firewall, which is needed for it to function properly.
```
