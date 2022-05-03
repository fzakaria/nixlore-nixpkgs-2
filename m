From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Tue, 03 May 2022 15:39:22 +0000
Message-ID: <170953.rc863914555@nixpkgs.nixlore.dev>
In-Reply-To: <170953.patch.0d98b85ed64f@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev> <170953.patch.0d98b85ed64f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r863914555
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/photoprism/package.json b/pkgs/servers/photoprism/package.json
> @@ -0,0 +1,129 @@
> [...]
> +    "vuetify": "^1.5.24",
> +    "webpack": "^5.66.0",
> +    "webpack-bundle-analyzer": "^4.5.0",
> +    "webpack-cli": "^4.9.1",
> +    "webpack-hot-middleware": "^2.25.1",
> +    "webpack-manifest-plugin": "^4.1.1",
> +    "webpack-md5-hash": "^0.0.6",
> +    "webpack-merge": "^5.8.0"

It would be nice if upstream used `devDependencies` for e.g. webpack. Then you could reduce the output size by running `npm prune --production`.
