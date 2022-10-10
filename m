From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] sbclPackages: fix build of Qt4 binding libraries
Date: Mon, 10 Oct 2022 17:34:12 +0000
Message-ID: <195393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195393
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes 64 builds in sbclPackages on Hydra https://hydra.nuddy.co/eval/320#tabs-now-succeed

I'm not sure if adding `smokegen` and `smokeqt` to `pkgs` is correct here. They are unmaintained, but are required by the Lisp binding libraries.

Mentioned in https://github.com/NixOS/nixpkgs/pull/193754

---
GitHub: https://github.com/NixOS/nixpkgs/pull/195393
base-commit: 6add2ee934880ee7361a334701595aa9fc268f58
