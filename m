From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: fix wireplumber with system-wide
Date: Sun, 19 Jun 2022 10:55:32 +0000
Message-ID: <178195.rc901086313@nixpkgs.nixlore.dev>
In-Reply-To: <178195.rc901063751@nixpkgs.nixlore.dev>
References: <178195@nixpkgs.nixlore.dev> <178195.rc901063751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178195#discussion_r901086313
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/wireplumber.nix b/nixos/modules/services/desktops/pipewire/wireplumber.nix
> @@ -37,11 +37,19 @@ in
>      environment.systemPackages = [ cfg.package ];
>  
>      environment.etc."wireplumber/main.lua.d/80-nixos.lua" = lib.mkIf (!pwUsedForAudio) {
> -     text = ''
> +      text = ''

Indeed. Apparently this just looked weird in my browser. I've just checked it locally.
