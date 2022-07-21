From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] `_module.specialArgs` + unit test for nixos/documentation module
Date: Thu, 21 Jul 2022 13:22:19 +0000
Message-ID: <181222.rc926669056@nixpkgs.nixlore.dev>
In-Reply-To: <181222.rc925561487@nixpkgs.nixlore.dev>
References: <181222@nixpkgs.nixlore.dev> <181222.rc925561487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181222#discussion_r926669056
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -266,6 +266,16 @@ rec {
>                turned off.
>              '';
>            };
> +
> +          _module.specialArgs = mkOption {

It sets the appropriate option flags, such as `readOnly`.
It sets the value as well, in `default`. Not sure if we want the default for docs. Maybe not actually. Will move that definition to `config`.
