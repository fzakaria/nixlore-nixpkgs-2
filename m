From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vscode, vscodium: 1.62.3 -> 1.63.0
Date: Thu, 09 Dec 2021 10:40:14 +0000
Message-ID: <149829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149829
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

It builds and launches but please just consider me as samuela's nixpkgs-upkeep bot.

https://code.visualstudio.com/updates/v1_63

Closes #149842
Closes #149843

###### Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
- [x] Runs the updateScript.
- [x] Makes it builds on x86_64-linux:

```diff
- substituteInPlace $unpacked/sudo-prompt/index.js \
+ substituteInPlace $unpacked/@vscode/sudo-prompt/index.js \
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/149829
base-commit: e3d3b001937ad45ad90ed32ae2e4642a7b335705
