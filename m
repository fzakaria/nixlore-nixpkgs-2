From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome: be pipewire by default
Date: Thu, 10 Mar 2022 15:39:41 +0000
Message-ID: <163075.rc823855686@nixpkgs.nixlore.dev>
In-Reply-To: <163075.rc823681406@nixpkgs.nixlore.dev>
References: <163075@nixpkgs.nixlore.dev> <163075.rc823681406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163075#discussion_r823855686
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
> @@ -166,7 +166,7 @@ in
>          # Enable CUPS to print documents.
>          # services.printing.enable = true;
>  
> -        # Enable sound.
> +        # Enable sound (may be already enabled by a desktop manager like gnome).

It is https://github.com/NixOS/nixpkgs/blob/e67dd381d33681ce876030db03bc1e58b6ad075d/nixos/modules/services/desktops/pipewire/pipewire.nix#L152-L153
