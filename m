From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: support foo-over-udp encapsulation
Date: Wed, 11 Aug 2021 15:20:26 +0000
Message-ID: <133486.rc686934363@nixpkgs.nixlore.dev>
In-Reply-To: <133486.patch.3e444d4022fc@nixpkgs.nixlore.dev>
References: <133486@nixpkgs.nixlore.dev> <133486.patch.3e444d4022fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133486#discussion_r686934363
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -804,6 +806,102 @@ in
>        });
>      };
>  
> +    networking.fous = mkOption {

Should we expand `fous` here? It isn't even expanded in the docstring. Might be good to do so.
