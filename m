From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh 1.6.2 -> 1.8.0
Date: Sat, 04 Mar 2023 06:00:38 +0000
Message-ID: <217459.rc1125370935@nixpkgs.nixlore.dev>
In-Reply-To: <217459.patch.2c02d0ba1168@nixpkgs.nixlore.dev>
References: <217459@nixpkgs.nixlore.dev> <217459.patch.2c02d0ba1168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217459#discussion_r1125370935
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mongosh/generate.sh b/pkgs/development/tools/mongosh/generate.sh
> @@ -1,13 +1,12 @@
> [...]
> -    --no-copy-node-env \
> -    --node-env ../../node-packages/node-env.nix \
> -    --input packages.json \
> -    --output packages.nix \
> -    --composition composition.nix \
> -    --strip-optional-dependencies \
> -    --nodejs-16
> +mkdir mongosh

Use `mktemp -d` here.
