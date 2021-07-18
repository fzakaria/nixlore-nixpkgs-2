From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[Backport_release-21.05]_treewide:_convert_all_?= =?utf-8?q?links_git.archlinux.org_to_github.com/archlinux=E2=80=A6?=
Date: Sun, 18 Jul 2021 10:39:46 +0000
Message-ID: <130530.c882035833@nixpkgs.nixlore.dev>
In-Reply-To: <130530@nixpkgs.nixlore.dev>
References: <130530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130530#issuecomment-882035833
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130530` at efd1d6fe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- split2flac

  2 packages skipped due to time constraints:

- digikam
- mixxx

  20 packages built successfully:

- abiword
- cuneiform
- faac
- hugin
- kid3
- lxqt.obconf-qt
- mediatomb
- mp4v2
- obconf
- openbox
- paperwork
- python38Packages.paperwork-backend
- python38Packages.paperwork-shell
- python38Packages.pyocr
- python39Packages.paperwork-backend
- python39Packages.paperwork-shell
- python39Packages.pyocr
- selinux-sandbox
- tageditor
- zoneminder

--------

Result of `nixpkgs-review pr 130530` at efd1d6fe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- digikam
- mixxx

  24 packages built successfully:

- abiword
- cinelerra
- cuneiform
- darkice
- faac
- hugin
- kid3
- lxqt.obconf-qt
- mediatomb
- mp4v2
- obconf
- openbox
- paperless
- paperwork
- python38Packages.paperwork-backend
- python38Packages.paperwork-shell
- python38Packages.pyocr
- python39Packages.paperwork-backend
- python39Packages.paperwork-shell
- python39Packages.pyocr
- selinux-sandbox
- split2flac
- tageditor
- zoneminder

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/graphics/cuneiform/default.nix:13:3:
```
   |
13 |   (fetchurl {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/window-managers/openbox/default.nix:62:3:
```
   |
62 |   meta = {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/office/abiword/default.nix:41:5:
```
   |
41 |     license = licenses.gpl3;
   |     ^
```
