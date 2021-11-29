From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 108: isync-1.4.3: 1 advisory [9.8]
Date: Mon, 29 Nov 2021 14:59:36 +0000
Message-ID: <147884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147884
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=isync&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=isync+in%3Apath&type=Code)

* [ ] [CVE-2021-44143](https://nvd.nist.gov/vuln/detail/CVE-2021-44143) CVSSv3=9.8 (nixos-unstable)

## CVE details

### CVE-2021-44143

A flaw was found in mbsync in isync 1.4.0 through 1.4.3. Due to an unchecked condition, a malicious or compromised IMAP server could use a crafted mail message that lacks headers (i.e., one that starts with an empty line) to provoke a heap overflow, which could conceivably be exploited for remote code execution.

-----
Scanned versions: nixos-unstable: 942eb9a335b.

Cc @lheckemann
Cc @primeos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147884
