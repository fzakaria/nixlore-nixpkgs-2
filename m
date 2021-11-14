From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] etcd: 3.4.16 -> 3.4.18, 3.3.25 -> 3.3.27, init 3.5.1
Date: Sun, 14 Nov 2021 01:14:04 +0000
Message-ID: <145795.rc748783851@nixpkgs.nixlore.dev>
In-Reply-To: <145795.patch.b295b07f2741@nixpkgs.nixlore.dev>
References: <145795@nixpkgs.nixlore.dev> <145795.patch.b295b07f2741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145795#discussion_r748783851
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/etcd.nix b/nixos/modules/services/misc/etcd.nix
> @@ -184,7 +190,7 @@ in {
>        };
>      };
>  
> -    environment.systemPackages = [ pkgs.etcd ];
> +    environment.systemPackages = [ cfg.package ];

This needs to be updated in the `serviceConfig` as well.
