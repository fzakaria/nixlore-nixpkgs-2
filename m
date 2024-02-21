From: "h3ndrik" <h3ndrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kasmweb: 1.12.0 -> 1.15.0
Date: Wed, 21 Feb 2024 12:56:12 +0000
Message-ID: <246777.rc1497495348@nixpkgs.nixlore.dev>
In-Reply-To: <246777.patch.5c1ed3ad5a60@nixpkgs.nixlore.dev>
References: <246777@nixpkgs.nixlore.dev> <246777.patch.5c1ed3ad5a60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246777#discussion_r1497495348
X-GitHub-Login: h3ndrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kasmweb/default.nix b/nixos/modules/services/web-apps/kasmweb/default.nix
> @@ -167,9 +159,11 @@ in
>      };
>  
>      virtualisation = {
> +      oci-containers.backend = "docker";

Can we get this running with podman's compatibility? If yes, this line could be dropped.
