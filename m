From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nzbhydra2: init at 3.8.0
Date: Wed, 07 Oct 2020 14:20:38 +0000
Message-ID: <99559.rc501052395@nixpkgs.nixlore.dev>
In-Reply-To: <99559.rc499255903@nixpkgs.nixlore.dev>
References: <99559@nixpkgs.nixlore.dev> <99559.rc499255903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99559#discussion_r501052395
X-GitHub-Login: JamieMagee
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

Changed it to `/var/lib/nzbhydra2`
