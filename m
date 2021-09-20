From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: inetutils-1.9.4: 1 advisory [6.5]
Date: Mon, 20 Sep 2021 13:15:42 +0000
Message-ID: <138674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138674
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=inetutils&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=inetutils+in%3Apath&type=Code)

* [ ] [CVE-2021-40491](https://nvd.nist.gov/vuln/detail/CVE-2021-40491) CVSSv3=6.5 (nixos-21.05)

## CVE details

### CVE-2021-40491

The ftp client in GNU Inetutils before 2.2 does not validate addresses returned by PASV/LSPV responses to make sure they match the server address. This is similar to CVE-2020-8284 for curl.

-----
Scanned versions: nixos-21.05: 6120ac5cd20.

Cc @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138674
