From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dpdk: 20.05 -> 21.02
Date: Wed, 19 May 2021 16:50:41 +0000
Message-ID: <122588.rc635419836@nixpkgs.nixlore.dev>
In-Reply-To: <122588.patch.a443ea7d0142@nixpkgs.nixlore.dev>
References: <122588@nixpkgs.nixlore.dev> <122588.patch.a443ea7d0142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122588#discussion_r635419836
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dpdk/default.nix b/pkgs/os-specific/linux/dpdk/default.nix
> @@ -1,21 +1,22 @@
>  { stdenv, lib
>  , kernel
>  , fetchurl
> +, fetchpatch

doesnt appear to be used
