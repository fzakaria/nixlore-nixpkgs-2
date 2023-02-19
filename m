From: "revuwa" <revuwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_eduke32_20221225_=E2=86=92_20230123_+_additiona?= =?utf-8?q?l_build_flag_request?=
Date: Sun, 19 Feb 2023 12:26:07 +0000
Message-ID: <217140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217140
X-GitHub-Login: revuwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: [eduke32](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/games/eduke32/default.nix)
- Latest released version: [20230123](https://dukeworld.com/eduke32/synthesis/latest/)

- Current version on the unstable channel: 20221225
- Current version on the stable/release channel: 20221026

- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@mikroskeem @svanderburg

-----

Note for maintainers: Please tag this issue in your PR.

###### Please add build flag voidsw

I realized through the [eduke32's changelog](https://dukeworld.com/eduke32/synthesis/latest/ChangeLog.txt), which refers to the source code of the following repo: "See https://voidpoint.io/terminx/eduke32 for more details.", that eduke32 seems to support Shadow Warrior, which the [eduke32 wiki](https://wiki.eduke32.com/wiki/Frequently_Asked_Questions) confirms with: "Shadow Warrior (Note: Supported by VoidSW ONLY, not EDuke32 itself!)".

Furthermore it seems that this "EDuke32's VoidSW launcher" (to run Shadow Warrior) could be build with a eduke32 build flag, as Gentoo did it, for example:
- https://bugs.gentoo.org/754951
- https://gitweb.gentoo.org/repo/gentoo.git/commit/?id=4888ef21474c75ca7570e356be326a66ee09f853

-> flag name="voidsw" Enable support for Shadow Warrior (Classic) through VoidSW

In addition to the apparently uninteresting project: [raze](https://github.com/NixOS/nixpkgs/issues/189163), this could be another option to start Shadow Warrior emulated under NixOS, or is there anything against it? What do you think?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217140
