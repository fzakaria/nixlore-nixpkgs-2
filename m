From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: NixOS `nixpkgs` registry pin as `nixos`
Date: Wed, 07 Dec 2022 18:11:19 +0000
Message-ID: <197424.rc1042531691@nixpkgs.nixlore.dev>
In-Reply-To: <197424.rc1042205503@nixpkgs.nixlore.dev>
References: <197424@nixpkgs.nixlore.dev> <197424.rc1042205503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197424#discussion_r1042531691
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -26,6 +26,7 @@
>                  system.nixos.versionSuffix =
>                    ".${final.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
>                  system.nixos.revision = final.mkIf (self ? rev) self.rev;
> +                nix.registry.nixos.flake = "${self}";

This would be my response: https://github.com/NixOS/nix/issues/7422#issuecomment-1341367725
