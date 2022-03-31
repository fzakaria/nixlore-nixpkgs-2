From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 112: zsh-5.8: 1 advisory [7.8]
Date: Thu, 31 Mar 2022 20:13:31 +0000
Message-ID: <166710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166710
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=zsh&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=zsh+in%3Apath&type=Code)

* [ ] [CVE-2021-45444](https://nvd.nist.gov/vuln/detail/CVE-2021-45444) CVSSv3=7.8 (nixos-21.11)

## CVE details

### CVE-2021-45444

In zsh before 5.8.1, an attacker can achieve code execution if they control a command output inside the prompt, as demonstrated by a %F argument. This occurs because of recursive PROMPT_SUBST expansion.

-----
Scanned versions: nixos-21.11: efea022d6fe.

Cc @pSub

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166710
