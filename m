From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: pure-ftpd-1.0.49: 1 advisory [7.5]
Date: Mon, 20 Sep 2021 13:21:42 +0000
Message-ID: <138693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138693
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=pure-ftpd&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=pure-ftpd+in%3Apath&type=Code)

* [ ] [CVE-2021-40524](https://nvd.nist.gov/vuln/detail/CVE-2021-40524) CVSSv3=7.5 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-40524

In Pure-FTPd 1.0.49, an incorrect max_filesize quota mechanism in the server allows attackers to upload files of unbounded size, which may lead to denial of service or a server hang. This occurs because a certain greater-than-zero test does not anticipate an initial -1 value.

-----
Scanned versions: nixos-21.05: 6120ac5cd20; nixos-unstable: bc9b956714e.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138693
