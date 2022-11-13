From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/firefox: add more options
Date: Sun, 13 Nov 2022 15:11:40 +0000
Message-ID: <201033.rc1020918642@nixpkgs.nixlore.dev>
In-Reply-To: <201033.patch.7370fcf51783@nixpkgs.nixlore.dev>
References: <201033@nixpkgs.nixlore.dev> <201033.patch.7370fcf51783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201033#discussion_r1020918642
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -49,42 +51,106 @@ in {
> [...]
> +      bukubrow = mkEnableOption (lib.mdDoc "Bukubrow support");
> +      ff2mpv = mkEnableOption (lib.mdDoc "ff2mpv support");
> +      fxCast = mkEnableOption (lib.mdDoc "fx_cast support");
> +      gsconnect = mkEnableOption (lib.mdDoc "GSConnect support");
> +      jabref = mkEnableOption (lib.mdDoc "JabRef support");
> +      passff = mkEnableOption (lib.mdDoc "PassFF support");
> +      tridactyl = mkEnableOption (lib.mdDoc "Tridactyl support");
> +      ugetIntegrator = mkEnableOption (lib.mdDoc "Uget Integrator support");

```suggestion
      browserpass = mkEnableOption (mdDoc "Browserpass support");
      bukubrow = mkEnableOption (mdDoc "Bukubrow support");
      ff2mpv = mkEnableOption (mdDoc "ff2mpv support");
      fxCast = mkEnableOption (mdDoc "fx_cast support");
      gsconnect = mkEnableOption (mdDoc "GSConnect support");
      jabref = mkEnableOption (mdDoc "JabRef support");
      passff = mkEnableOption (mdDoc "PassFF support");
      tridactyl = mkEnableOption (mdDoc "Tridactyl support");
      ugetIntegrator = mkEnableOption (mdDoc "Uget Integrator support");
```
