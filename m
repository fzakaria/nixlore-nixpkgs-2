From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: libzapojit-0.0.3: 1 advisory [5.9]
Date: Mon, 20 Sep 2021 13:21:33 +0000
Message-ID: <138685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138685
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=libzapojit&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libzapojit+in%3Apath&type=Code)

* [ ] [CVE-2021-39360](https://nvd.nist.gov/vuln/detail/CVE-2021-39360) CVSSv3=5.9 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-39360

In GNOME libzapojit through 0.0.3, zpj-skydrive.c does not enable TLS certificate verification on the SoupSessionSync objects it creates, leaving users vulnerable to network MITM attacks. NOTE: this is similar to CVE-2016-20011.

-----
Scanned versions: nixos-21.05: 6120ac5cd20; nixos-unstable: bc9b956714e.

Cc @dasj19
Cc @hedning
Cc @jtojnar
Cc @maxeaubrey

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138685
