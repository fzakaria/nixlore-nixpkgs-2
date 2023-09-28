From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] `lib.fileset.trace`, `lib.fileset.traceVal`: init
Date: Thu, 28 Sep 2023 00:34:46 +0000
Message-ID: <256417.rc1339376980@nixpkgs.nixlore.dev>
In-Reply-To: <256417.rc1339129180@nixpkgs.nixlore.dev>
References: <256417@nixpkgs.nixlore.dev> <256417.rc1339129180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256417#discussion_r1339376980
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -228,18 +235,114 @@ rec {
> [...]
> +          # TODO: Consider removing that information from the internal representation for performance.
> +          # The file types can still be printed by querying them only during tracing
> +          " (${tree})";
> +
> +      # Only for attribute set trees
> +      traceTreeAttrs = prevLine: indent: tree:
> +        # Make sure to print the previous line first
> +        # TODO: This won't be necessary once https://github.com/NixOS/nixpkgs/pull/256544 is merged

Already updated at the time you submitted the review :laughing:
