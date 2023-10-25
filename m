From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf: introduce new upstream versioning scheme
Date: Wed, 25 Oct 2023 01:02:20 +0000
Message-ID: <258409.c1778307979@nixpkgs.nixlore.dev>
In-Reply-To: <258409@nixpkgs.nixlore.dev>
References: <258409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258409#issuecomment-1778307979
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's eval failures

```
pkgsCross.aarch64-multiplatform.protobuf_24`

error: attribute 'protobuf24_4' missing

       at /home/artturin/nixgits/my-nixpkgs/pkgs/development/libraries/protobuf/generic.nix:60:7:

           59|       # re-use the executable generated as part of the build
           60|       buildPackages."protobuf${protobufVersion}"
             |       ^
           61|     ];
```
same for all the other protobufs too
