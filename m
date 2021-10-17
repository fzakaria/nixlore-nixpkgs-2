From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perl: set 'configurePlatforms = [];' to prepare for default change
Date: Sun, 17 Oct 2021 15:09:21 +0000
Message-ID: <142002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142002
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prepare for default 'configurePlatforms = [ "build" "host" ];': perl
does not support gnu-stile target specification.

Extracted from PR#87909.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142002
base-commit: 49b132183a94c3ce5f8db6570c75293348e16daf
