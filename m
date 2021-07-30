From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: jetty-9.4.41.v20210516: 1 advisory [5.3]
Date: Fri, 30 Jul 2021 19:34:03 +0000
Message-ID: <132133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132133
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=jetty&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=jetty+in%3Apath&type=Code)

* [x] [CVE-2021-34429](https://nvd.nist.gov/vuln/detail/CVE-2021-34429) CVSSv3=5.3 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-34429

For Eclipse Jetty versions 9.4.37-9.4.42, 10.0.1-10.0.5 & 11.0.1-11.0.5, URIs can be crafted using some encoded characters to access the content of the WEB-INF directory and/or bypass some security constraints. This is a variation of the vulnerability reported in CVE-2021-28164/GHSA-v7ff-8wcx-gmc5.

-----
Scanned versions: nixos-21.05: 2262d7863a6; nixos-unstable: 1905f5f2e55.

Cc @emmanuelrosa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132133
