From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linux: simplify and document kernel customisation
Date: Wed, 21 Dec 2022 23:32:55 +0000
Message-ID: <207095.rc1054936353@nixpkgs.nixlore.dev>
In-Reply-To: <207095.patch.f677cbabe93e@nixpkgs.nixlore.dev>
References: <207095@nixpkgs.nixlore.dev> <207095.patch.f677cbabe93e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207095#discussion_r1054936353
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
> @@ -78,14 +78,6 @@ in
> [...]
> -    minimal = mkOption {
> -      type = types.bool;
> -      default = false;
> -      description = mdDoc ''
> -        Enable to configure all [{option}`nodes`](#test-opt-nodes) to run with a minimal kernel.
> -      '';
> -    };
> -

Could you add a `mkRemovedOptionModule` for this in `nixos/lib/testing/legacy.nix`?
