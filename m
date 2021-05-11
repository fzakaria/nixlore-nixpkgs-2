From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-bisect-rustc: init at 0.6.0
Date: Tue, 11 May 2021 10:13:24 +0000
Message-ID: <122561.c838211798@nixpkgs.nixlore.dev>
In-Reply-To: <122561@nixpkgs.nixlore.dev>
References: <122561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122561#issuecomment-838211798
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122561` at 0351d75b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cargo-bisect-rustc

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/rust/cargo-bisect-rustc/default.nix:30:61:
```
   |
30 |           libPath = "$ORIGIN/../lib:${lib.makeLibraryPath [ zlib ]}";
   |                                                             ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/rust/cargo-bisect-rustc/default.nix:40:36:
```
   |
40 |     lib.optionals stdenv.isLinux [ patchelfPatch ];
   |                                    ^
```
