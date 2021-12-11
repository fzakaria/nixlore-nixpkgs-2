From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/podman: Fix AppArmor support
Date: Sat, 11 Dec 2021 19:30:35 +0000
Message-ID: <146969.rc767186242@nixpkgs.nixlore.dev>
In-Reply-To: <146969.rc767186212@nixpkgs.nixlore.dev>
References: <146969@nixpkgs.nixlore.dev> <146969.rc767186212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146969#discussion_r767186242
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

Also, the same feedback as in my other comment applies, isn't this something that the apparmor module should add? (I don't know, this is a question, not a request for changes).
