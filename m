From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Tue, 17 Jan 2023 19:21:00 +0000
Message-ID: <210423.rc1072696324@nixpkgs.nixlore.dev>
In-Reply-To: <210423.rc1069322415@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.rc1069322415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1072696324
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +95,114 @@ let
> [...]
> +
> +  - Equivalent to whether some subpath exists that can be appended to the first path to get the second path:
> +
> +        isDescendantOf p q <-> exists s . p + ("/" + s) == q
> +
> +  - isDescendantOf is a non-strict partial order over the set of all path values:
> +
> +    https://en.wikipedia.org/wiki/Partially_ordered_set#Non-strict_partial_order

Gonna change this a bit, markdown isn't rendered here, same for the other mentions of reference links
