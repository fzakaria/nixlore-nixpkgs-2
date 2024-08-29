From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.importApply: init
Date: Thu, 29 Aug 2024 20:58:00 +0000
Message-ID: <230588.rc1737180716@nixpkgs.nixlore.dev>
In-Reply-To: <230588.patch.df67f1ff7993@nixpkgs.nixlore.dev>
References: <230588@nixpkgs.nixlore.dev> <230588.patch.df67f1ff7993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230588#discussion_r1737180716
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1204,6 +1204,48 @@ let
> [...]
> +        { lib, config, ... }:
> +        {
> +          options = ...;
> +          config = ... bar ...;
> +        }
> +
> +  */
> +  importApply =

Although hold on, not sure about the name, isn't there something more module system specific we could pick? Ideas:
- `importApplyModule`
- `moduleImportApply`
- `lib.modules.importApply`
