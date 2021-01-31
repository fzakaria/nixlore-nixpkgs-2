From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Sun, 31 Jan 2021 06:14:54 +0000
Message-ID: <100057.rc567372565@nixpkgs.nixlore.dev>
In-Reply-To: <100057.patch.949363932fd1@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev> <100057.patch.949363932fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#discussion_r567372565
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -359,13 +363,14 @@ in
> [...]
>  
>        # Update the start menu for each user that is currently logged in
>        system.userActivationScripts.plasmaSetup = activationScript;
>  
>        nixpkgs.config.firefox.enablePlasmaBrowserIntegration = true;
>      })
>    ];
> +  disabledModules =["services/x11/desktop-managers/plasma5.nix"];

surely this shouldn't be here
