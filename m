From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: fix define-tag option
Date: Sat, 29 May 2021 10:01:55 +0000
Message-ID: <124799.rc641918631@nixpkgs.nixlore.dev>
In-Reply-To: <124799.rc641812951@nixpkgs.nixlore.dev>
References: <124799@nixpkgs.nixlore.dev> <124799.rc641812951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124799#discussion_r641918631
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -95,6 +105,16 @@ in {
>          '';
>        };
>  
> +      tags = mkOption {

Is that better?
