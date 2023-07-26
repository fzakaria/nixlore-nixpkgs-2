From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Wed, 26 Jul 2023 21:03:37 +0000
Message-ID: <177272.rc1275482041@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc1275408912@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc1275408912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r1275482041
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -117,28 +124,105 @@ let
> [...]
> -        or removed without prior notice.
> -      '';
> -    };
> -
>      checkMeta = mkOption {
>        type = types.bool;
> -      default = false;
> +      default = true;

You apparently [tried this before](https://github.com/NixOS/nixpkgs/pull/191171#issuecomment-1260692375) but it [was reverted](https://github.com/NixOS/nixpkgs/pull/194058).
