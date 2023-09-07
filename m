From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tests.cc-wrapper: run on more compilers
Date: Thu, 07 Sep 2023 01:46:24 +0000
Message-ID: <253752.rc1317994314@nixpkgs.nixlore.dev>
In-Reply-To: <253752.patch.2d15039387a2@nixpkgs.nixlore.dev>
References: <253752@nixpkgs.nixlore.dev> <253752.patch.2d15039387a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253752#discussion_r1317994314
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix

`tests.cc-wrapper.gccMultiStdenv` fails with 
```
cc-wrapper-test-gcc> checking whether sanitizers are fully functional... ./sanitizers: error while loading shared libraries: libstdc++.so.6: wrong ELF class: ELFCLASS32
```
