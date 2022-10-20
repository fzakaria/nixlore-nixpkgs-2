From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Add option to influence override strategies in systemd units
Date: Thu, 20 Oct 2022 07:50:52 +0000
Message-ID: <186314.rc1000265751@nixpkgs.nixlore.dev>
In-Reply-To: <186314.patch.6d313530993c@nixpkgs.nixlore.dev>
References: <186314@nixpkgs.nixlore.dev> <186314.patch.6d313530993c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186314#discussion_r1000265751
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
> @@ -48,6 +48,18 @@ in rec {
>        '';
>      };
>  
> +    representation = mkOption {

What about `useDropin` or `asDropin` instead? I'd probably not understand what this is doing, just by looking at the configuration name.
