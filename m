From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Mon, 11 Sep 2023 08:12:40 +0000
Message-ID: <241973.rc1321158365@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1320746404@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1320746404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1321158365
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/synapse-workers.nix b/nixos/tests/matrix/synapse-workers.nix
> @@ -0,0 +1,53 @@
> [...]
> +      };
> +  };
> +
> +  testScript = ''
> +    start_all()
> +
> +    homeserver.wait_for_unit("matrix-synapse.service");
> +    homeserver.wait_for_unit("matrix-synapse-worker-federation_sender.service");

Yep, this was meant for a different thread. Now it's actually done though.
