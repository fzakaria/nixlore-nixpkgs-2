From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fzf fails to find perl
Date: Mon, 24 Aug 2020 13:44:56 +0000
Message-ID: <96178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96178
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I use fzf to search history and after updating to nixos-unstable today saw ctrl+r fails with `perl: can not find binary` or something similar.
Seems like fzf-history-widget()  (fzf 0.22)  references perl like `selected=( $(fc -rl 1 | perl -ne 'print if !$seen{(/^\s*[0-9]+\s+(.*)/, $1)}++' |` 

the package doesn't list perl as a dependency. As a quickfix, I've installed perl globally.
CC @zowoq

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96178
