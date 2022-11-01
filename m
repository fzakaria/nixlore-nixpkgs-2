From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vsce: init at 2.14.0
Date: Tue, 01 Nov 2022 11:36:11 +0000
Message-ID: <197299.rc1010336044@nixpkgs.nixlore.dev>
In-Reply-To: <197299.r1163196661@nixpkgs.nixlore.dev>
References: <197299@nixpkgs.nixlore.dev> <197299.r1163196661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197299#discussion_r1010336044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vsce/generate.sh b/pkgs/development/tools/vsce/generate.sh
> @@ -0,0 +1,20 @@
> [...]
> +    --no-copy-node-env \
> +    --node-env ../../node-packages/node-env.nix \
> +    --input packages.json \
> +    --output gen/packages.nix \
> +    --composition gen/composition.nix \
> +    --strip-optional-dependencies
> +
> +popd 1>/dev/null

We don't need to go back
