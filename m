From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.path.hasPrefix, lib.path.removePrefix: init
Date: Fri, 13 Jan 2023 11:53:50 +0000
Message-ID: <210423.rc1069323296@nixpkgs.nixlore.dev>
In-Reply-To: <210423.patch.e797a07a75e2@nixpkgs.nixlore.dev>
References: <210423@nixpkgs.nixlore.dev> <210423.patch.e797a07a75e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210423#discussion_r1069323296
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -92,8 +95,114 @@ let
> [...]
> +        isDescendantOf p q <-> exists s . p + ("/" + s) == q
> +
> +  - isDescendantOf is a non-strict partial order over the set of all path values:
> +
> +    https://en.wikipedia.org/wiki/Partially_ordered_set#Non-strict_partial_order
> +
> +  - isProperDescendantOf is the corresponding strict partial order
> +    (https://en.wikipedia.org/wiki/Partially_ordered_set#Correspondence_of_strict_and_non-strict_partial_order_relations):

Use reference link, as above
