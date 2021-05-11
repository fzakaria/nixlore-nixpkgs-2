From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dpdk: 20.05 -> 21.02
Date: Tue, 11 May 2021 15:09:56 +0000
Message-ID: <122588.rc630265356@nixpkgs.nixlore.dev>
In-Reply-To: <122588.patch.a443ea7d0142@nixpkgs.nixlore.dev>
References: <122588@nixpkgs.nixlore.dev> <122588.patch.a443ea7d0142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122588#discussion_r630265356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dpdk/default.nix b/pkgs/os-specific/linux/dpdk/default.nix
> @@ -11,11 +11,11 @@ let
>  
>  in stdenv.mkDerivation rec {
>    name = "dpdk-${version}" + lib.optionalString mod "-${kernel.version}";

Maybe split to pname + version.
