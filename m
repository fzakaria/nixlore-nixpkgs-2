From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nzbhydra2: init at 3.8.0
Date: Sun, 04 Oct 2020 15:02:11 +0000
Message-ID: <99559.rc499255903@nixpkgs.nixlore.dev>
In-Reply-To: <99559.patch.feb63511c637@nixpkgs.nixlore.dev>
References: <99559@nixpkgs.nixlore.dev> <99559.patch.feb63511c637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99559#discussion_r499255903
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nzbhydra2.nix b/nixos/modules/services/misc/nzbhydra2.nix
> @@ -0,0 +1,79 @@
> [...]
> +in {
> +  options = {
> +    services.nzbhydra2 = {
> +      enable = mkEnableOption "NZBHydra2";
> +
> +      dataDir = mkOption {
> +        type = types.str;
> +        default = "/var/lib/nzbhydra2/.config/NZBHydra2";

Why not `/var/lib/nzbhydra2`?
