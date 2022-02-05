From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vscode, vscodium: 1.63.2 -> 1.64.0
Date: Sat, 05 Feb 2022 04:50:51 +0000
Message-ID: <158200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158200
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/microsoft/vscode/releases/tag/1.64.0
https://github.com/VSCodium/vscodium/releases/tag/1.64.0

###### Things done

- [x] Applied the `git diff` patch from [here](https://github.com/samuela/nixpkgs-upkeep/runs/5074919265) and [here](https://github.com/samuela/nixpkgs-upkeep/runs/5074919301).
- [x] Make it built on x86_64-linux.
- [x] See if vscode, vscode-fhs, vscodium launches and opens files.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/158200
base-commit: 9f697d60e4d9f08eacf549502528bfaed859d33b
