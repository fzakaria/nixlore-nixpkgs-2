From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] less.nix: fix escape
Date: Sat, 20 Mar 2021 22:17:35 +0000
Message-ID: <117066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117066
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$$` does not escape `$`
`\$` does

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117066
base-commit: 2adc24feb8a2c43505c0d6d1015b1cde2165f9d3
