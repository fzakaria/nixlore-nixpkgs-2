From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: enable cleanOnBoot by default
Date: Wed, 14 Jun 2023 14:04:21 +0000
Message-ID: <237759.rc1229677164@nixpkgs.nixlore.dev>
In-Reply-To: <237759.rc1229587835@nixpkgs.nixlore.dev>
References: <237759@nixpkgs.nixlore.dev> <237759.rc1229587835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237759#discussion_r1229677164
X-GitHub-Login: rapenne-s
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

I'm fine to write the release note, but I'd prefer first to know if this change is OK with the community or not. Does it sound reasonable?
