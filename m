From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Wed, 17 Mar 2021 13:59:27 +0000
Message-ID: <100057.rc596044476@nixpkgs.nixlore.dev>
In-Reply-To: <100057.patch.949363932fd1@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev> <100057.patch.949363932fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#discussion_r596044476
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -370,6 +364,7 @@ in
>  
>        # Update the start menu for each user that is currently logged in
>        system.userActivationScripts.plasmaSetup = activationScript;
> +      services.xserver.displayManager.setupCommands = startplasma;

`startplasma` -> `plasmaSetupCommands`/`setupCommands`/`plasmaSetup`?
