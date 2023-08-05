From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig_0_11: init
Date: Sat, 05 Aug 2023 14:56:04 +0000
Message-ID: <247259.rc1285070878@nixpkgs.nixlore.dev>
In-Reply-To: <247259.rc1285067578@nixpkgs.nixlore.dev>
References: <247259@nixpkgs.nixlore.dev> <247259.rc1285067578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247259#discussion_r1285070878
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/0.11.nix b/pkgs/development/compilers/zig/0.11.nix
> @@ -0,0 +1,34 @@
> [...]
> +, cmake
> +, llvmPackages
> +, libxml2
> +, zlib
> +, coreutils
> +}@args:
> +
> +import ./generic.nix args "sha256-iuU1fzkbJxI+0N1PiLQM013Pd1bzrgqkbIyTxo5gB2I=" {

> Is there any serious drawback on `removeAttrs`, like a mass rebuild?

No, it just takes a little more code to implement, I will switch to that
