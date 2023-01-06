From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xastir: add support for ax25 interfaces
Date: Fri, 06 Jan 2023 16:01:46 +0000
Message-ID: <207571.rc1063562272@nixpkgs.nixlore.dev>
In-Reply-To: <207571.patch.fcc5799d0e02@nixpkgs.nixlore.dev>
References: <207571@nixpkgs.nixlore.dev> <207571.patch.fcc5799d0e02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207571#discussion_r1063562272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xastir.nix b/nixos/modules/programs/xastir.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +let
> +  cfg = config.programs.xastir;
> +in {
> +  meta.maintainers = with maintainers; [ melling ];
> +
> +  options.programs.xastir = {
> +    enable = mkEnableOption (mdDoc "Enable Xastir Graphical APRS client");

mkEnableOption prefixes the string. It looks now like: ``Whether to enable Enable Xastir Graphical APRS client.``
