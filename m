From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-bin: 1.7.1 -> 1.8.0
Date: Sat, 06 Mar 2021 04:54:20 +0000
Message-ID: <115166.rc588832887@nixpkgs.nixlore.dev>
In-Reply-To: <115166.patch.d852ce11c33d@nixpkgs.nixlore.dev>
References: <115166@nixpkgs.nixlore.dev> <115166.patch.d852ce11c33d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115166#discussion_r588832887
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/bin.nix b/pkgs/development/python-modules/pytorch/bin.nix
> @@ -19,7 +19,7 @@ let
>    platform = if stdenv.isDarwin then "darwin" else "linux";
>    srcs = import ./binary-hashes.nix version;
>    unsupported = throw "Unsupported system";

This variable is only used once and thus could be inlined.
