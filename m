From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] urbit: 0.7.3 -> 1.15
Date: Sun, 01 Jan 2023 01:16:10 +0000
Message-ID: <208483.rc1059694012@nixpkgs.nixlore.dev>
In-Reply-To: <208483.patch.0c41362df9c9@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev> <208483.patch.0c41362df9c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483#discussion_r1059694012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/urbit/sources.nix b/pkgs/misc/urbit/sources.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "0k7jq2nb4ad9ajkr6wc4w2yy2f2hkwm3nkbj2pklqgwsg6flxzwg";
> +  };
> +  softfloat3 = fetchFromGitHub {
> +    owner = "urbit";
> +    repo = "berkeley-softfloat-3";
> +    rev = "ec4c7e31b32e07aad80e52f65ff46ac6d6aad986";
> +    sha256 = "1lz4bazbf7lns1xh8aam19c814a4n4czq5xsq5rmi9sgqw910339";
> +  };

Unless they are auto generated please move them into the packages itself.
