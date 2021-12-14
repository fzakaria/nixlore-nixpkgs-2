From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 109: keepalived-2.2.2: 1 advisory [5.4]
Date: Tue, 14 Dec 2021 13:53:40 +0000
Message-ID: <150683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150683
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=keepalived&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=keepalived+in%3Apath&type=Code)

* [ ] [CVE-2021-44225](https://nvd.nist.gov/vuln/detail/CVE-2021-44225) CVSSv3=5.4 (nixos-21.05)

## CVE details

### CVE-2021-44225

In Keepalived through 2.2.4, the D-Bus policy does not sufficiently restrict the message destination, allowing any user to inspect and manipulate any property. This leads to access-control bypass in some situations in which an unrelated D-Bus system service has a settable (writable) property

-----
Scanned versions: nixos-21.05: 3b422991781.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150683
