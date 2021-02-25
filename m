From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfsutils: avoid hard links
Date: Thu, 25 Feb 2021 16:32:22 +0000
Message-ID: <114370.c786032459@nixpkgs.nixlore.dev>
In-Reply-To: <114370@nixpkgs.nixlore.dev>
References: <114370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114370#issuecomment-786032459
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114370` at 018a400e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- jfsutils <https://gist.github.com/c807e129495c61469374082f0808bc1b>

  4 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/filesystems/jfsutils/default.nix:35:3:
```
   |
35 |   meta = with lib; {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/filesystems/jfsutils/default.nix:12:5:
```
   |
12 |     ./types.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/filesystems/jfsutils/default.nix:13:5:
```
   |
13 |     ./hardening-format.patch
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/filesystems/jfsutils/default.nix:38:5:
```
   |
38 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 114370` at 018a400e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- jfsutils <https://gist.github.com/950b8efd7ddc222b65719dcf7dacd398>

  4 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/filesystems/jfsutils/default.nix:35:3:
```
   |
35 |   meta = with lib; {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/filesystems/jfsutils/default.nix:12:5:
```
   |
12 |     ./types.patch
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/filesystems/jfsutils/default.nix:13:5:
```
   |
13 |     ./hardening-format.patch
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/filesystems/jfsutils/default.nix:38:5:
```
   |
38 |     license = licenses.gpl3;
   |     ^
```
