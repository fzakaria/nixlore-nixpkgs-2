From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tools: add desktopConfiguration option (to seed configuration into configuration.nix)
Date: Mon, 12 Oct 2020 13:13:34 +0000
Message-ID: <100199.rc503287168@nixpkgs.nixlore.dev>
In-Reply-To: <100199.patch.99d511124620@nixpkgs.nixlore.dev>
References: <100199@nixpkgs.nixlore.dev> <100199.patch.99d511124620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100199#discussion_r503287168
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
> @@ -184,6 +184,13 @@ in
>  
>    config = mkMerge [
>      (mkIf cfg.enable {
> +      system.nixos-generate-config.desktopConfiguration = ''

```suggestion
      # Seed our configuration into nixos-generate-config
      system.nixos-generate-config.desktopConfiguration = ''
```

also comment here
