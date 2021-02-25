From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plymouth: use bgrt theme
Date: Thu, 25 Feb 2021 20:18:55 +0000
Message-ID: <114000.rc583139917@nixpkgs.nixlore.dev>
In-Reply-To: <114000.patch.9e84dc00b007@nixpkgs.nixlore.dev>
References: <114000@nixpkgs.nixlore.dev> <114000.patch.9e84dc00b007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114000#discussion_r583139917
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/plymouth.nix b/nixos/modules/system/boot/plymouth.nix
> @@ -127,21 +156,29 @@ in
> [...]
> -      # copy themes into working directory for patching
> +      # Copy themes into working directory for patching
>        mkdir themes
> -      # use -L to copy the directories proper, not the symlinks to them
> -      cp -r -L ${themesEnv}/share/plymouth/themes/{text,details,${cfg.theme}} themes
>  
> -      # patch out any attempted references to the theme or plymouth's themes directory
> +      # Use -L to copy the directories proper, not the symlinks to them.

Could you also mention why?
