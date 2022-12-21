From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linux: simplify and document kernel customisation
Date: Wed, 21 Dec 2022 23:46:32 +0000
Message-ID: <207095.rc1054943570@nixpkgs.nixlore.dev>
In-Reply-To: <207095.rc1054936353@nixpkgs.nixlore.dev>
References: <207095@nixpkgs.nixlore.dev> <207095.rc1054936353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207095#discussion_r1054943570
X-GitHub-Login: ncfavier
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

Sure, although using it already causes an error because `cifs_timeout_2_6_38` was removed aeons ago.
