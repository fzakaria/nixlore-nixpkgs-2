From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: exim-4.94.2: 1 advisory [7.5]
Date: Mon, 20 Sep 2021 13:15:24 +0000
Message-ID: <138658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138658
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=exim&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=exim+in%3Apath&type=Code)

* [ ] [CVE-2021-38371](https://nvd.nist.gov/vuln/detail/CVE-2021-38371) CVSSv3=7.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-38371

The STARTTLS feature in Exim through 4.94.2 allows response injection (buffering) during MTA SMTP sending.

-----
Scanned versions: nixos-21.05: 6120ac5cd20; nixos-unstable: bc9b956714e.

Cc @4z3
Cc @ajs124
Cc @dasJ

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138658
