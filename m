From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: build in release mode instead of debug mode
Date: Thu, 03 Jun 2021 15:07:23 +0000
Message-ID: <125505.c853942624@nixpkgs.nixlore.dev>
In-Reply-To: <125505@nixpkgs.nixlore.dev>
References: <125505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125505#issuecomment-853942624
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125505` at 23f75688 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- keepassxc

  4 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

asciidoctor is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/misc/keepassx/community.nix:98:3:
```
   |
98 |   buildInputs = [
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/misc/keepassx/community.nix:64:5:
```
   |
64 |     ./darwin.patch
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
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/misc/keepassx/community.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
