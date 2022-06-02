From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: init at 1.5.0
Date: Thu, 02 Jun 2022 19:05:35 +0000
Message-ID: <161942.rc888294252@nixpkgs.nixlore.dev>
In-Reply-To: <161942.patch.fdd7b027c7d5@nixpkgs.nixlore.dev>
References: <161942@nixpkgs.nixlore.dev> <161942.patch.fdd7b027c7d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161942#discussion_r888294252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mongosh/generate.sh b/pkgs/development/tools/mongosh/generate.sh
> @@ -0,0 +1,21 @@
> [...]
> +node2nix \
> +    --no-copy-node-env \
> +    --node-env ../../node-packages/node-env.nix \
> +    --input packages.json \
> +    --output gen/packages.nix \
> +    --composition gen/composition.nix \
> +    --strip-optional-dependencies \
> +    --nodejs-16

This does not match top-level
