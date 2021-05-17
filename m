From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: add readline support, slight refactor
Date: Mon, 17 May 2021 00:52:27 +0000
Message-ID: <123307.c841909781@nixpkgs.nixlore.dev>
In-Reply-To: <123307@nixpkgs.nixlore.dev>
References: <123307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123307#issuecomment-841909781
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123307` at 0cf055df run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- keepassxc

  4 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/misc/keepassx/community.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

asciidoctor is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/keepassx/community.nix:99:3:
```
   |
99 |   buildInputs = [
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/keepassx/community.nix:66:5:
```
   |
66 |     ./darwin.patch
   |     ^
```
- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/applications/misc/keepassx/community.nix:5:3:
```
  |
5 | , makeWrapper
  |   ^
```
--------

Result of `nixpkgs-review pr 123307` at 0cf055df run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- keepassxc
