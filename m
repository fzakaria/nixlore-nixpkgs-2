From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/logiops: init
Date: Sat, 30 Jul 2022 04:09:05 +0000
Message-ID: <167388.rc933727593@nixpkgs.nixlore.dev>
In-Reply-To: <167388.r1056189603@nixpkgs.nixlore.dev>
References: <167388@nixpkgs.nixlore.dev> <167388.r1056189603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167388#discussion_r933727593
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -334,6 +334,78 @@ rec {
>  ${expr "" v}
>  </plist>'';
> 
> +  toLibconfig = { }:

This can't currently generate valid config for the example. :(
