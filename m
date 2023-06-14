From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: enable cleanOnBoot by default
Date: Wed, 14 Jun 2023 13:04:13 +0000
Message-ID: <237759.rc1229587835@nixpkgs.nixlore.dev>
In-Reply-To: <237759.patch.9e0a8b2c2c02@nixpkgs.nixlore.dev>
References: <237759@nixpkgs.nixlore.dev> <237759.patch.9e0a8b2c2c02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237759#discussion_r1229587835
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
> @@ -16,7 +16,7 @@ in
>      boot.tmp = {
>        cleanOnBoot = mkOption {
>          type = types.bool;
> -        default = false;
> +        default = true;

Shouldn't this change be documented in the release notes?
