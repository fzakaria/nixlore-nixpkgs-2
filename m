From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 110: sssd-2.6.0: 1 advisory [8.8]
Date: Mon, 17 Jan 2022 10:28:46 +0000
Message-ID: <155351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155351
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=sssd&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=sssd+in%3Apath&type=Code)

* [ ] [CVE-2021-3621](https://nvd.nist.gov/vuln/detail/CVE-2021-3621) CVSSv3=8.8 (nixos-21.11)

## CVE details

### CVE-2021-3621

A flaw was found in SSSD, where the sssctl command was vulnerable to shell command injection via the logs-fetch and cache-expire subcommands. This flaw allows an attacker to trick the root user into running a specially crafted sssctl command, such as via sudo, to gain root access. The highest threat from this vulnerability is to confidentiality, integrity, as well as system availability.

-----
Scanned versions: nixos-21.11: 3ddd960a3b5.

Cc @e-user
Cc @illustris

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155351
