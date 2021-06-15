From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dart: 2.12.2 -> 2.13.1
Date: Tue, 15 Jun 2021 19:58:17 +0000
Message-ID: <126979.rc652108748@nixpkgs.nixlore.dev>
In-Reply-To: <126979.patch.f3b913e07cc8@nixpkgs.nixlore.dev>
References: <126979@nixpkgs.nixlore.dev> <126979.patch.f3b913e07cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126979#discussion_r652108748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
> @@ -2,33 +2,36 @@
> [...]
> +        "${base}/stable/release/${version}/sdk/dartsdk-macos-${x86_64}-release.zip";
> +      sha256 = "0kb6r2rmp5d0shvgyy37fmykbgww8qaj4f8k79rmqfv5lwa3izya";
>      };
>      "${version}-x86_64-linux" = fetchurl {
> -      url = "${base}/stable/release/${version}/sdk/dartsdk-linux-${x86_64}-release.zip";
> -      sha256 = "1gg210gf4yif3bl9k19znkndc4c1cd529xwxpi20ykaw3zfxxz2z";
> +      url =
> +        "${base}/stable/release/${version}/sdk/dartsdk-linux-${x86_64}-release.zip";

```suggestion
      url = "${base}/stable/release/${version}/sdk/dartsdk-linux-${x86_64}-release.zip";
```
