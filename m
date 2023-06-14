From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: enable cleanOnBoot by default
Date: Wed, 14 Jun 2023 13:51:39 +0000
Message-ID: <237759.rc1229657431@nixpkgs.nixlore.dev>
In-Reply-To: <237759.rc1229587835@nixpkgs.nixlore.dev>
References: <237759@nixpkgs.nixlore.dev> <237759.rc1229587835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237759#discussion_r1229657431
X-GitHub-Login: RaitoBezarius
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

Yes it would require an entry in the release notes
