From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_vala:_0.54.2_=E2=86=92_0.54.3?=
Date: Sat, 20 Nov 2021 15:05:01 +0000
Message-ID: <146766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146766
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I guess this has been reviewed in https://github.com/NixOS/nixpkgs/pull/145211#issuecomment-964284639 but was dropped later?

https://ftp.gnome.org/pub/GNOME/sources/vala/0.54/vala-0.54.3.news
https://gitlab.gnome.org/GNOME/vala/-/compare/0.54.2...0.54.3

* Various improvements and bug fixes:
  - codegen: Actually free data when using "remove(_all)"
    on GLib.Queue/(S)List [#1238 <https://gitlab.gnome.org/GNOME/vala/issues/1238>]
  - vala:
    + Parameter following ellipsis parameter is not allowed [#1237 <https://gitlab.gnome.org/GNOME/vala/issues/1237>]
    + More thorough check of ValueType and set CodeNode.error on failure
    + Really check compatiblity of error types for delegate symbol
    + Correctly output signature of callable throwing error
    + Report error for non ErrorType in throws
    + Implement CodeWriter.visit_foreach_statement()/visit_catch_clause()
  - parser: Make sure ErrorCodes are accessible as needed
  - girparser: Add support for "ref_/ref_sink_/unref_function"
    metadata for classes [#1233 <https://gitlab.gnome.org/GNOME/vala/issues/1233>]

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/146766
base-commit: 75ceb8957b581e3058a96bf97e459439b7e5877a
