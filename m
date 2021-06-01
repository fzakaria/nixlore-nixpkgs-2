From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containerd: improve zfs support
Date: Tue, 01 Jun 2021 18:21:45 +0000
Message-ID: <125169.rc643380766@nixpkgs.nixlore.dev>
In-Reply-To: <125169.rc643237494@nixpkgs.nixlore.dev>
References: <125169@nixpkgs.nixlore.dev> <125169.rc643237494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125169#discussion_r643380766
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containerd.nix b/nixos/modules/virtualisation/containerd.nix
> @@ -13,10 +15,21 @@ in
>  
>      configFile = lib.mkOption {
>        default = null;
> -      description = "path to containerd config file";
> +      description = ''
> +       Path to containerd config file.
> +       Setting this option will override any configuration applied by the settings option.

Sounds excellent! :+1:
