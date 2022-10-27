From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: move enable option out of let in
Date: Thu, 27 Oct 2022 21:48:33 +0000
Message-ID: <197867.rc1007409778@nixpkgs.nixlore.dev>
In-Reply-To: <197867.patch.5f03b6ddfc27@nixpkgs.nixlore.dev>
References: <197867@nixpkgs.nixlore.dev> <197867.patch.5f03b6ddfc27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197867#discussion_r1007409778
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/container-config.nix b/nixos/modules/virtualisation/container-config.nix
> @@ -7,6 +7,9 @@ with lib;
>    config = mkIf config.boot.isContainer {
>  
>      # Disable some features that are not useful in a container.
> +
> +    console.enable = false;

maybe mkDefault like the other lines?
