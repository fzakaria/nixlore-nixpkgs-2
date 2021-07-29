From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] vagrant: 2.2.17 -> 2.2.18
Date: Thu, 29 Jul 2021 14:53:40 +0000
Message-ID: <131957.c889214319@nixpkgs.nixlore.dev>
In-Reply-To: <131957@nixpkgs.nixlore.dev>
References: <131957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131957#issuecomment-889214319
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131957` at 4dd3d351 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vagrant

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/vagrant/default.nix:54:5:
```
   |
54 |     ./unofficial-installation-nowarn.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/vagrant/default.nix:55:5:
```
   |
55 |     ./use-system-bundler-version.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/vagrant/default.nix:56:5:
```
   |
56 |     ./0004-Support-system-installed-plugins.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/vagrant/default.nix:57:5:
```
   |
57 |     ./0001-Revert-Merge-pull-request-12225-from-chrisroberts-re.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 131957` at 4dd3d351 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vagrant

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/vagrant/default.nix:54:5:
```
   |
54 |     ./unofficial-installation-nowarn.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/vagrant/default.nix:57:5:
```
   |
57 |     ./0001-Revert-Merge-pull-request-12225-from-chrisroberts-re.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/vagrant/default.nix:55:5:
```
   |
55 |     ./use-system-bundler-version.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/vagrant/default.nix:56:5:
```
   |
56 |     ./0004-Support-system-installed-plugins.patch
   |     ^
```
