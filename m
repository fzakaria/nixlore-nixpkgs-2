From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dk: init at 1.9
Date: Mon, 29 May 2023 15:33:15 +0000
Message-ID: <234680.rc1209418605@nixpkgs.nixlore.dev>
In-Reply-To: <234680.rc1208808449@nixpkgs.nixlore.dev>
References: <234680@nixpkgs.nixlore.dev> <234680.rc1208808449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234680#discussion_r1209418605
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/dk.nix b/nixos/modules/services/x11/window-managers/dk.nix
> @@ -0,0 +1,36 @@
> [...]
> +in
> +
> +{
> +  options = {
> +    services.xserver.windowManager.dk = {
> +      enable = mkEnableOption (lib.mdDoc "dk");
> +
> +      package = mkOption {

Because it is shorter and it's a typical design pattern in NixOS modules.
