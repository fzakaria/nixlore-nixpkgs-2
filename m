From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php: Update extensions and packages
Date: Wed, 02 Mar 2022 14:01:17 +0000
Message-ID: <158098.rc817718033@nixpkgs.nixlore.dev>
In-Reply-To: <158098.patch.3163feb3a8a4@nixpkgs.nixlore.dev>
References: <158098@nixpkgs.nixlore.dev> <158098.patch.3163feb3a8a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158098#discussion_r817718033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/redis/default.nix b/pkgs/development/php-packages/redis/default.nix
> @@ -1,10 +1,14 @@
> [...]
> -
>    version = "5.3.7";
> -  sha256 = "sha256-uVgWbM2k9AvRfGmY+eIjkCGuZERnzYrVwV3vQgqtZbA=";
> +
> +  src = fetchFromGitHub {
> +    owner = "phpredis";
> +    repo = "phpredis";
> +    rev = "${version}";

```suggestion
    rev = version;
```
