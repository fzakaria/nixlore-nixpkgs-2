From: "yaymukund" <yaymukund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: 2021-07-12 -> 2021-07-26
Date: Sat, 31 Jul 2021 22:09:00 +0000
Message-ID: <131502.rc680415364@nixpkgs.nixlore.dev>
In-Reply-To: <131502.patch.67efb9a7634a@nixpkgs.nixlore.dev>
References: <131502@nixpkgs.nixlore.dev> <131502.patch.67efb9a7634a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131502#discussion_r680415364
X-GitHub-Login: yaymukund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/rust-analyzer/build-deps/package.json b/pkgs/misc/vscode-extensions/rust-analyzer/build-deps/package.json
> @@ -6,20 +6,20 @@
> [...]
> -    "tslib": "^2.0.3",
> -    "typescript": "^4.1.2",
> +    "mocha": "^9.0.2",
> +    "rollup": "^2.51.1",
> +    "tslib": "^2.3.0",
> +    "typescript": "^4.3.5",
>      "typescript-formatter": "^7.2.2",
>      "vsce": "=1.88.0",

I do not know if it matters, but this is [different from the version specified upstream](https://github.com/rust-analyzer/rust-analyzer/blob/2021-07-26/editors/code/package.json#L59). How is this file generated / what is it meant to track?
