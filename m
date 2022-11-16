From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Wed, 16 Nov 2022 10:05:04 +0000
Message-ID: <189977.rc1023784304@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1014280334@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1014280334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1023784304
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/wrapper/default.nix b/pkgs/development/compilers/swift/wrapper/default.nix
> @@ -0,0 +1,59 @@
> +{ lib
> +, stdenv
> +, swift
> +, wrapperParams ? swift._wrapperParams
> +, useSwiftDriver ? true, swift-driver
> +}:
> +
> +stdenv.mkDerivation (wrapperParams // {

If we can drop it, let's drop it. Otherwise, I'm fine with the order, since there is a reason.
