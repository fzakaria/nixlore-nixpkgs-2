From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide (darwin): fix or enable darwin build for many packages (3)
Date: Mon, 08 Mar 2021 18:16:49 +0000
Message-ID: <115424.rc589643362@nixpkgs.nixlore.dev>
In-Reply-To: <115424.patch.a903fedd90d7@nixpkgs.nixlore.dev>
References: <115424@nixpkgs.nixlore.dev> <115424.patch.a903fedd90d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115424#discussion_r589643362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ceptre/default.nix b/pkgs/development/interpreters/ceptre/default.nix
> @@ -20,6 +20,6 @@ stdenv.mkDerivation {
>      description = "A linear logic programming language for modeling generative interactive systems";
>      homepage = "https://github.com/chrisamaphone/interactive-lp";
>      maintainers = with maintainers; [ pSub ];
> -    platforms = with platforms; linux;
> +    platforms = with platforms; unix;

```suggestion
    platforms = platforms.unix;
```
