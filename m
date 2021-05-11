From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup-toolchain-install-master: init at 1.7.3
Date: Tue, 11 May 2021 09:57:21 +0000
Message-ID: <122558.c838190480@nixpkgs.nixlore.dev>
In-Reply-To: <122558@nixpkgs.nixlore.dev>
References: <122558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122558#issuecomment-838190480
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122558` at b3ebf762 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rustup-toolchain-install-master

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/rust/rustup-toolchain-install-master/default.nix:41:36:
```
   |
41 |     lib.optionals stdenv.isLinux [ patchelfPatch ];
   |                                    ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/rust/rustup-toolchain-install-master/default.nix:31:61:
```
   |
31 |           libPath = "$ORIGIN/../lib:${lib.makeLibraryPath [ zlib ]}";
   |                                                             ^
```
--------

Result of `nixpkgs-review pr 122558` at 9e56af55 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rustup-toolchain-install-master
