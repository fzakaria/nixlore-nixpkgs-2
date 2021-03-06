From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-bin: 1.7.1 -> 1.8.0
Date: Sat, 06 Mar 2021 06:37:38 +0000
Message-ID: <115166.rc588842918@nixpkgs.nixlore.dev>
In-Reply-To: <115166.rc588832887@nixpkgs.nixlore.dev>
References: <115166@nixpkgs.nixlore.dev> <115166.rc588832887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115166#discussion_r588842918
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/bin.nix b/pkgs/development/python-modules/pytorch/bin.nix
> @@ -19,7 +19,7 @@ let
>    platform = if stdenv.isDarwin then "darwin" else "linux";
>    srcs = import ./binary-hashes.nix version;
>    unsupported = throw "Unsupported system";

Well, there are many variables only used once, and the line where it is used would get a bit long/tedious if it is inlined.
