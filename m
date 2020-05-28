From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/system/boot/networkd: enable socket activation
Date: Thu, 28 May 2020 09:10:43 +0000
Message-ID: <89064.rc431692910@nixpkgs.nixlore.dev>
In-Reply-To: <89064.r419919809@nixpkgs.nixlore.dev>
References: <89064@nixpkgs.nixlore.dev> <89064.r419919809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89064#discussion_r431692910
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -1179,6 +1179,7 @@ in
>  
>        systemd.additionalUpstreamSystemUnits = [
>          "systemd-networkd.service" "systemd-networkd-wait-online.service"
> +        "systemd-networkd.socket"

Please put each list item in its own newline and sort.
