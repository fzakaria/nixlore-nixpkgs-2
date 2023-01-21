From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/43] [staging] merge master into staging after #206742
Date: Sat, 21 Jan 2023 16:24:41 +0000
Message-ID: <211960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211960
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes


Difference with current staging:
```
4 packages added:
larynx (init at 0.0.2) larynx-train (init at 0.0.2) python310Packages.larynx-train (init at 0.0.2) vscode-extensions.colejcummins.llvm-syntax-highlighting (init at 0.0.3)

29 packages updated:
actionlint (1.6.22 → 1.6.23) brook (20221010 → 20230101) buildkite-agent (3.42.0 → 3.43.1) cargo-limit (0.0.9 → 0.0.10) copyq (6.3.2 → 6.4.0) easycrypt fstar graphql-engine isso jasmin-compiler maestro (1.19.0 → 1.19.5) mangal (4.0.5 → 4.0.6) matrix-dendrite newsflash (2.2.3 → 2.2.4) nixos-install-tools ocaml4.14.0-batteries ocaml4.14.0-telegraml-unstable open-pdf-sign (0.1.2 → 0.1.3) openai postgresql-test-hook python3.10-openai python3.10-pandas-stubs python3.10-pyreadstat python3.11-openai python3.11-pandas-stubs python3.11-pyreadstat readstat satysfi texlab (5.0.0 → 5.1.0)
```

ocaml stuff, fstar and jasmin is expected, postgresql-test-hook and dendrite as well. The complicated merge conflicts were about swift, stdenv, and qt6 so it seems the resolution is ok.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/211960
base-commit: ec773a0b5548d1dca984b51aca52b5925c0a6944
