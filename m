From: "Renha" <Renha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package wkhtmltopdf wants a patched qt
Date: Fri, 12 Feb 2021 17:32:03 +0000
Message-ID: <112926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112926
X-GitHub-Login: Renha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
While trying to use wkhtmltopdf I could not use some of its features because it complains that it needs a patched qt which is located at https://github.com/wkhtmltopdf/qt 


### Steps to reproduce
Run `wkhtmltopdf` with an option `--enable-forms` and observe a message stating that qt is unpatched.


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-134-generic, Ubuntu, 18.04.5 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(tecon-user): `"nixpkgs-20.09.2555.41dddb12837"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112926
