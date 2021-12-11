From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/podman: Fix AppArmor support
Date: Sat, 11 Dec 2021 19:29:58 +0000
Message-ID: <146969.rc767186212@nixpkgs.nixlore.dev>
In-Reply-To: <146969.patch.edfb8a3c51d0@nixpkgs.nixlore.dev>
References: <146969@nixpkgs.nixlore.dev> <146969.patch.edfb8a3c51d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146969#discussion_r767186212
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
> @@ -141,6 +142,10 @@ in
>          };
>        };
>  
> +      security.apparmor.includes."tunables/global" = ''

Could you add a comment describing what this is trying to accomplish?
I'm not familiar enough with apparmor to understand this.
