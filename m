From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foonathan-memory: init at 0.7-3
Date: Mon, 27 Nov 2023 08:55:58 +0000
Message-ID: <254526.rc1405832584@nixpkgs.nixlore.dev>
In-Reply-To: <254526.rc1405477559@nixpkgs.nixlore.dev>
References: <254526@nixpkgs.nixlore.dev> <254526.rc1405477559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254526#discussion_r1405832584
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foonathan-memory/package.nix b/pkgs/by-name/fo/foonathan-memory/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  version = builtins.replaceStrings [ "-" ] [ "." ] version;
> +
> +  src = fetchFromGitHub {
> +    owner = "foonathan";
> +    repo = "memory";
> +    rev = "v${version}";
> +    hash = "sha256-nLBnxPbPKiLCFF2TJgD/eJKJJfzktVBW3SRW2m3WK/s=";
> +  };

I'm now using the `0.7-3` version as is. Thanks for the suggestion.
