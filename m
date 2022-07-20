From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] `_module.specialArgs` + unit test for nixos/documentation module
Date: Wed, 20 Jul 2022 12:45:14 +0000
Message-ID: <181222.rc925561487@nixpkgs.nixlore.dev>
In-Reply-To: <181222.patch.bf5b75864dbc@nixpkgs.nixlore.dev>
References: <181222@nixpkgs.nixlore.dev> <181222.patch.bf5b75864dbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181222#discussion_r925561487
X-GitHub-Login: infinisil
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

I don't see this being used in the rest of this PR, is this necessary?
