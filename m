From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openblas: apply patch to prevent SIGILL on aarch64
Date: Sat, 20 Mar 2021 10:03:35 +0000
Message-ID: <117004.rc598091405@nixpkgs.nixlore.dev>
In-Reply-To: <117004.rc598056276@nixpkgs.nixlore.dev>
References: <117004@nixpkgs.nixlore.dev> <117004.rc598056276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117004#discussion_r598091405
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -116,6 +116,15 @@ stdenv.mkDerivation rec {
>      sha256 = "14jxh0v3jfbw4mfjx4mcz4dd51lyq7pqvh9k8dg94539ypzjr2lj";
>    };
>  
> +  # remove this when updating from 0.3.13

I have changed the comment so that it's accurate again in https://github.com/NixOS/nixpkgs/pull/117004/commits/7d472d8ecafa28851e142e8ceef8b65a48b35c9d.
