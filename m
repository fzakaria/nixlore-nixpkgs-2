From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cloud-init: fix hostname and resolvconf configuration
Date: Thu, 27 Oct 2022 06:41:13 +0000
Message-ID: <193715.rc1006457318@nixpkgs.nixlore.dev>
In-Reply-To: <193715.rc1004643333@nixpkgs.nixlore.dev>
References: <193715@nixpkgs.nixlore.dev> <193715.rc1004643333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193715#discussion_r1006457318
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cloud-init.nix b/nixos/tests/cloud-init.nix
> @@ -49,19 +49,17 @@ let
>                gateway: '12.34.56.9'
>            - type: nameserver
>              address:
> -            - '8.8.8.8'
> +            - '6.7.8.9'

Sure, I'll add a comment in the next PR involving cloud-init
