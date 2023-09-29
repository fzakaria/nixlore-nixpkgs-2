From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: init module
Date: Fri, 29 Sep 2023 02:33:15 +0000
Message-ID: <245184.rc1340836361@nixpkgs.nixlore.dev>
In-Reply-To: <245184.rc1273005753@nixpkgs.nixlore.dev>
References: <245184@nixpkgs.nixlore.dev> <245184.rc1273005753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245184#discussion_r1340836361
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/audiobookshelf.nix b/nixos/modules/services/web-apps/audiobookshelf.nix
> @@ -0,0 +1,113 @@
> [...]
> +      description = lib.mdDoc ''
> +        Configuration directory Audiobookshelf will use.
> +      '';
> +    };
> +
> +    metadataDir = mkOption {
> +      type = types.str;
> +      default = "/var/lib/audiobookshelf";

> see my other comment about the option of doing this implicitly through `dataDir` instead of explicitly

For other readers, looks like https://github.com/NixOS/nixpkgs/pull/245184/files#r1277315936 is that comment.
