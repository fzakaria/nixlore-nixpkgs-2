From: "wietsedv" <wietsedv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: init module
Date: Fri, 28 Jul 2023 09:22:49 +0000
Message-ID: <245184.rc1277320219@nixpkgs.nixlore.dev>
In-Reply-To: <245184.rc1273005753@nixpkgs.nixlore.dev>
References: <245184@nixpkgs.nixlore.dev> <245184.rc1273005753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245184#discussion_r1277320219
X-GitHub-Login: wietsedv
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

Similarly, I agree that the metadata directory should be `/var/lib/audiobookshelf/metadata`, but see my other comment about the option of doing this implicitly through `dataDir` instead of explicitly.
