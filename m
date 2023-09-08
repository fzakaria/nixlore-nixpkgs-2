From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Add declarationPositions
Date: Fri, 08 Sep 2023 09:48:49 +0000
Message-ID: <249243.rc1319638338@nixpkgs.nixlore.dev>
In-Reply-To: <249243.rc1310006524@nixpkgs.nixlore.dev>
References: <249243@nixpkgs.nixlore.dev> <249243.rc1310006524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249243#discussion_r1319638338
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules/declaration-positions.nix b/lib/tests/modules/declaration-positions.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +      # Simulates various patterns of generating modules such as
> +      # programs.firefox.nativeMessagingHosts.ff2mpv. We don't expect to get
> +      # line numbers for these, but we can fall back on knowing the file.
> +      options.generated = discardPositions {
> +        line15 = lib.mkOption {
> +          type = lib.types.int;
> +        };

yes, and test added
