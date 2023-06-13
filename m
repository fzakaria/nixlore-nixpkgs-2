From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_gtk3_3.24.37_=E2=86=92_3.24.38?=
Date: Tue, 13 Jun 2023 00:27:39 +0000
Message-ID: <237452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237452
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: [gtk3](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/gtk/3.x.nix)
- Latest released version: 3.24.38
- Current version on the unstable channel: 3.24.37
- Current version on the stable/release channel: 3.24.37
- Release [Notes](https://gitlab.gnome.org/GNOME/gtk/-/blob/3e6fd55ee00d4209ce2f2af292829e4d6f674adc/NEWS)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

(teams.gnome.members):
@bobby285271
@hedning
@jtojnar
@dasj19
@maxeaubrey

-----

Note for maintainers: Please tag this issue in your PR.

Reason for request: gtk3.24.37 modified freedesktop startup notifications (fixing it in some people's setups, breaking it in others). 3.24.38 includes a fix for the breaking people (specific to Wayland users using a compositor that doesn't support startup notifications). Ideally would like a [backport] to 23.05 (so people on the upgrade path don't find this broken as I did).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237452
