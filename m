From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] flutter: 3.3.3 -> 3.7.12, add Linux desktop support during development, improve wrapping, patching and determinism
Date: Sun, 16 Apr 2023 19:46:30 +0000
Message-ID: <201027.rc1168009461@nixpkgs.nixlore.dev>
In-Reply-To: <201027.patch.9f05297dc887@nixpkgs.nixlore.dev>
References: <201027@nixpkgs.nixlore.dev> <201027.patch.9f05297dc887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201027#discussion_r1168009461
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/list-dart-deps/default.nix b/pkgs/build-support/dart/list-dart-deps/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv
> +, dart
> +, jq
> +}:
> +deps:
> +
> +builtins.fromJSON (builtins.readFile (stdenv.mkDerivation {

why is this needed?

also I think this is ifd?
