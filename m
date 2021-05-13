From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/dendrite: init
Date: Thu, 13 May 2021 16:57:21 +0000
Message-ID: <121777.rc631958740@nixpkgs.nixlore.dev>
In-Reply-To: <121777.patch.94e89ada9d05@nixpkgs.nixlore.dev>
References: <121777@nixpkgs.nixlore.dev> <121777.patch.94e89ada9d05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121777#discussion_r631958740
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dendrite.nix b/nixos/tests/dendrite.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +    testScript = ''
> +      start_all()
> +
> +      with subtest("start the homeserver"):
> +          homeserver.succeed(
> +              "/run/current-system/specialisation/running/bin/switch-to-configuration test >&2"
> +          )

This shouldn't be necessary.
