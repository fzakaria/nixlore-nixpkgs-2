From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice: no longer shows up in Gnome applications drawer
Date: Sat, 11 Mar 2023 16:43:35 +0000
Message-ID: <220693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220693
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/pull/219166 , the LibreOffice applications no longer show up in the Gnome application drawer.

The `share/applications/*.desktop` do seem to be part of the derivation output, though they refer to a `libreoffice7.3` executable which AFAICS does not exist. Before https://github.com/NixOS/nixpkgs/pull/219166 these desktop files pointed to a `libreoffice` executable, which used to be a symlink to `soffice`, but which also disappeared.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220693
