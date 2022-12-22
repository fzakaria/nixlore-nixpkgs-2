From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linux: simplify and document kernel customisation
Date: Thu, 22 Dec 2022 00:57:58 +0000
Message-ID: <207095.rc1054985662@nixpkgs.nixlore.dev>
In-Reply-To: <207095.rc1054936353@nixpkgs.nixlore.dev>
References: <207095@nixpkgs.nixlore.dev> <207095.rc1054936353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207095#discussion_r1054985662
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

I wrote https://github.com/NixOS/nixpkgs/pull/207187 to resolve this tech debt, but don't block this PR for it.
