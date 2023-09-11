From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.memcache: init at 8.2
Date: Mon, 11 Sep 2023 11:11:31 +0000
Message-ID: <254537.rc1321382101@nixpkgs.nixlore.dev>
In-Reply-To: <254537.patch.1b04b02b35be@nixpkgs.nixlore.dev>
References: <254537@nixpkgs.nixlore.dev> <254537.patch.1b04b02b35be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254537#discussion_r1321382101
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/memcache/default.nix b/pkgs/development/php-packages/memcache/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildPecl rec {
> +  pname = "memcache";
> +  version = "8.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "websupport-sk";
> +    repo = "pecl-memcache";
> +    rev = "${version}";

```suggestion
    rev = version;
```
