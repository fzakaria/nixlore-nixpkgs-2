From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: fetchmail-6.4.21: 1 advisory [5.9]
Date: Mon, 20 Sep 2021 13:15:27 +0000
Message-ID: <138661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138661
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=fetchmail&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=fetchmail+in%3Apath&type=Code)

* [ ] [CVE-2021-39272](https://nvd.nist.gov/vuln/detail/CVE-2021-39272) CVSSv3=5.9 (nixos-unstable)

## CVE details

### CVE-2021-39272

Fetchmail before 6.4.22 fails to enforce STARTTLS session encryption in some circumstances, such as a certain situation with IMAP and PREAUTH.

-----
Scanned versions: nixos-unstable: bc9b956714e.

Cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138661
