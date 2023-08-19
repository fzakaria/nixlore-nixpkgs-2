From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ufbt: init at 0.2.4.3
Date: Sat, 19 Aug 2023 04:37:19 +0000
Message-ID: <250092.rc1299087157@nixpkgs.nixlore.dev>
In-Reply-To: <250092.patch.c54bfde21578@nixpkgs.nixlore.dev>
References: <250092@nixpkgs.nixlore.dev> <250092.patch.c54bfde21578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250092#discussion_r1299087157
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/ufbt/default.nix b/pkgs/development/tools/build-managers/ufbt/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "0.2.4.3";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "flipperdevices";
> +    repo = "flipperzero-ufbt";
> +    rev = "v${version}";
> +    sha256 = "gnSuwCRj8PFCuhEUP/B4YIjcLlY29527WWmjQQw7RkQ=";

```suggestion
    hash = "sha256-gnSuwCRj8PFCuhEUP/B4YIjcLlY29527WWmjQQw7RkQ=";
```
