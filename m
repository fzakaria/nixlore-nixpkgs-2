From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] eval-config.nix: there is no _module in lib.evalModules`s return
Date: Tue, 30 Mar 2021 15:02:08 +0000
Message-ID: <118077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118077
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also `inherit (_module.args) pkgs;` might be removed, it was broken for long time which ensures nobody uses it

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118077
base-commit: 151d746ab5476fa36727e5d76b85fb8616069bd3
