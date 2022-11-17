From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/firefox: add more options
Date: Thu, 17 Nov 2022 21:50:55 +0000
Message-ID: <201033.rc1025768756@nixpkgs.nixlore.dev>
In-Reply-To: <201033.patch.7370fcf51783@nixpkgs.nixlore.dev>
References: <201033@nixpkgs.nixlore.dev> <201033.patch.7370fcf51783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201033#discussion_r1025768756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -49,42 +51,106 @@ in {
> [...]
> +      bukubrow = mkEnableOption (mdDoc "Bukubrow support");
> +      ff2mpv = mkEnableOption (mdDoc "ff2mpv support");
> +      fxCast = mkEnableOption (mdDoc "fx_cast support");
> +      gsconnect = mkEnableOption (mdDoc "GSConnect support");
> +      jabref = mkEnableOption (mdDoc "JabRef support");
> +      passff = mkEnableOption (mdDoc "PassFF support");
> +      tridactyl = mkEnableOption (mdDoc "Tridactyl support");
> +      ugetIntegrator = mkEnableOption (mdDoc "Uget Integrator support");

Can we express this a bit smarter and shorter?
