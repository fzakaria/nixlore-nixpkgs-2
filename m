From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf3_21: 3.21.2 -> 21.5, update versioning scheme
Date: Mon, 26 Sep 2022 19:02:12 +0000
Message-ID: <191207.c1258476933@nixpkgs.nixlore.dev>
In-Reply-To: <191207@nixpkgs.nixlore.dev>
References: <191207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191207#issuecomment-1258476933
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I try to cross-compile, I get this:

```
rick@nixos-asus:~/nixpkgs$ nix build .#pkgsCross.aarch64-multiplatform.protobuf_21
error: attribute 'protobuf21_5' missing

       at /nix/store/pycf5k246bmfz21fnl96a2m4yxdl84wy-source/pkgs/development/libraries/protobuf/generic-v3-cmake.nix:65:7:

           64|       # re-use the executable generated as part of the build
           65|       buildPackages."protobuf${protobufVersion}"
             |       ^
           66|     ];
(use '--show-trace' to show detailed location information)

```

If I add the alias `protobuf21_5`, it works.
