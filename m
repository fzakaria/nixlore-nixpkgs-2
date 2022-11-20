From: "panda2134" <panda2134@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] netlify-cli: 6.13.2 -> 12.2.4, esbuild_netlify: 0.13.6 -> 0.14.39
Date: Sun, 20 Nov 2022 15:05:12 +0000
Message-ID: <201937.rc1027304901@nixpkgs.nixlore.dev>
In-Reply-To: <201937.patch.2ff4e9ea8463@nixpkgs.nixlore.dev>
References: <201937@nixpkgs.nixlore.dev> <201937.patch.2ff4e9ea8463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201937#discussion_r1027304901
X-GitHub-Login: panda2134
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/netlify-cli/generate.sh b/pkgs/development/web/netlify-cli/generate.sh
> @@ -2,13 +2,13 @@
> [...]
>  node2nix \
>    --input $src/package.json \
>    --lock $src/npm-shrinkwrap.json \
>    --output node-packages.nix \
>    --composition composition.nix \
>    --node-env node-env.nix \
> -  --nodejs-14 \
> +  --nodejs-16 \

I bumped NodeJS dependency since Node14 is getting EOL soon. Maybe we can switch to Node18?
