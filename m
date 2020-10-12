From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Mon, 12 Oct 2020 00:08:48 +0000
Message-ID: <100120.rc502985326@nixpkgs.nixlore.dev>
In-Reply-To: <100120.patch.05e0e96c3a8f@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev> <100120.patch.05e0e96c3a8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#discussion_r502985326
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/cpupower-gui.nix b/nixos/modules/services/desktops/cpupower-gui.nix
> @@ -0,0 +1,21 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.cpupower-gui;
> +in {
> +  options = {
> +    services.cpupower-gui = {
> +      enable = mkEnableOption "cpupower-gui";

please add description
```suggestion
      enable = mkEnableOption "cpupower-gui";
      description = ''
        ...
      '';
```
