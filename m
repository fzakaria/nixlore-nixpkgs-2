From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.apple_sdk_11_0.libpm: init
Date: Wed, 28 Dec 2022 12:48:20 +0000
Message-ID: <207512.rc1058325838@nixpkgs.nixlore.dev>
In-Reply-To: <207512.rc1058300469@nixpkgs.nixlore.dev>
References: <207512@nixpkgs.nixlore.dev> <207512.rc1058300469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207512#discussion_r1058325838
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/libpm.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/libpm.nix
> @@ -0,0 +1,23 @@
> +{ stdenvNoCC, buildPackages, MacOSX-SDK }:
> +
> +let self = stdenvNoCC.mkDerivation {

But `self` is still used in `passthru.tbdRewrites`.
