From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add `developDerivation`
Date: Thu, 22 Dec 2022 18:35:36 +0000
Message-ID: <206915.rc1055750444@nixpkgs.nixlore.dev>
In-Reply-To: <206915.rc1052637027@nixpkgs.nixlore.dev>
References: <206915@nixpkgs.nixlore.dev> <206915.rc1052637027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206915#discussion_r1055750444
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/get-env.sh.nix b/pkgs/stdenv/generic/get-env.sh.nix
> @@ -0,0 +1,136 @@
> +builtins.toFile "get-env.sh" ''

I agree that we should just have it be a `get-env.sh` file, especially if the point of this PR is to move the `nix-shell`/`nix develop` code into nixpkgs as you [suggested here](https://github.com/NixOS/nixpkgs/pull/206915#discussion_r1052693116).
