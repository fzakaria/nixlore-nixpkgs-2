From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Tue, 03 May 2022 16:22:39 +0000
Message-ID: <170953.rc863953958@nixpkgs.nixlore.dev>
In-Reply-To: <170953.rc863914555@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev> <170953.rc863914555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r863953958
X-GitHub-Login: Misterio77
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

I think it makes sense too. 

Upstream says webpack already keeps the bundle small enough: https://github.com/photoprism/photoprism/issues/1342

Should we patch it?
