From: "tomcur" <tomcur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] compilers/nim: do not modify hardening flags
Date: Tue, 18 Jul 2023 13:04:06 +0000
Message-ID: <243803.rc1266744176@nixpkgs.nixlore.dev>
In-Reply-To: <243803.patch.2517cc70db45@nixpkgs.nixlore.dev>
References: <243803@nixpkgs.nixlore.dev> <243803.patch.2517cc70db45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243803#discussion_r1266744176
X-GitHub-Login: tomcur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/nim-packages/regex/default.nix b/pkgs/development/nim-packages/regex/default.nix
> @@ -1,8 +1,16 @@
> [...]
> +buildNimPackage (final: {
> +  pname = "regex";
> +  version = "0.20.2";
> +  src = fetchFromGitHub {
> +    owner = "nitely";
> +    repo = "nim-regex";
> +    rev = "v${final.version}";
> +    hash = "sha256-QD7X1QTAKHYa2+QiYjrQq74CnEafwq/RsshlW2yZqmI=";

```suggestion
    hash = "sha256-VViDf0uD6bj9WOO827NRbLUt+PgBPEmz/A/DDRCrHpc=";
```
