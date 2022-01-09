From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_vala:_0.54.5_=E2=86=92_0.54.6?=
Date: Sun, 09 Jan 2022 01:40:08 +0000
Message-ID: <154088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154088
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://gitlab.gnome.org/GNOME/vala/raw/0.48.21/NEWS
https://gitlab.gnome.org/GNOME/vala/raw/0.52.9/NEWS
https://gitlab.gnome.org/GNOME/vala/raw/0.54.6/NEWS

Same changes for 0.48, 0.52 (#154086) and 0.54 (#154088):

Various improvements and bug fixes:
  - codegen:
    + Allow boxing of non-external SimpleType structs [#1273 <https://gitlab.gnome.org/GNOME/vala/issues/1273>]
    + Cast given default-value of struct with possible member initializer [#1272 <https://gitlab.gnome.org/GNOME/vala/issues/1272>]
    + Clear existing length values when revisiting a slice expression [#1274 <https://gitlab.gnome.org/GNOME/vala/issues/1274>]
  - vala:
    + Allow unsafe assignment of integer to enum while reporting a notice
    + Non nullable enum types are simple types [#1268 <https://gitlab.gnome.org/GNOME/vala/issues/1268>]
    + Correctly replace "in" expression in pre-/postconditions of method [#1269 <https://gitlab.gnome.org/GNOME/vala/issues/1269>]

Bindings:

  - gio-2.0: Add custom MemoryOutputStream.with_*data() wrappers [#1271 <https://gitlab.gnome.org/GNOME/vala/issues/1271>]

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/154088
base-commit: 77f02854488a9bf8ef7db1a28d57e616d3424bcd
