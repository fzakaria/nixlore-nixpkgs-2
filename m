From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] etcd: 3.4.16 -> 3.4.18, 3.3.25 -> 3.3.27, init 3.5.1
Date: Sun, 14 Nov 2021 01:23:09 +0000
Message-ID: <145795.rc748784368@nixpkgs.nixlore.dev>
In-Reply-To: <145795.rc748783851@nixpkgs.nixlore.dev>
References: <145795@nixpkgs.nixlore.dev> <145795.rc748783851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145795#discussion_r748784368
X-GitHub-Login: bryanasdev000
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

Done.
