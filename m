From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: disable by default
Date: Thu, 24 Sep 2020 20:31:57 +0000
Message-ID: <98629.rc494593201@nixpkgs.nixlore.dev>
In-Reply-To: <98629.patch.12075cee2100@nixpkgs.nixlore.dev>
References: <98629@nixpkgs.nixlore.dev> <98629.patch.12075cee2100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98629#discussion_r494593201
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
> @@ -253,7 +253,7 @@ in
>        fontconfig = {
>          enable = mkOption {
>            type = types.bool;
> -          default = true;
> +          default = false;

I think this should be changed only for `stateVersion` ≥ 21.03.
