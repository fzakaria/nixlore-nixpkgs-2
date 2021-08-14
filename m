From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 105: atomicparsley-20210124.204813.840499f: 2 advisories [9.8]
Date: Sat, 14 Aug 2021 10:40:58 +0000
Message-ID: <133947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133947
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=atomicparsley&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=atomicparsley+in%3Apath&type=Code)

* [ ] [CVE-2021-37232](https://nvd.nist.gov/vuln/detail/CVE-2021-37232) CVSSv3=9.8 (nixos-21.05)
* [ ] [CVE-2021-37231](https://nvd.nist.gov/vuln/detail/CVE-2021-37231) CVSSv3=5.5 (nixos-21.05)

## CVE details

### CVE-2021-37232

A stack overflow vulnerability occurs in Atomicparsley 20210124.204813.840499f through APar_read64() in src/util.cpp due to the lack of buffer size of uint32_buffer while reading more bytes in APar_read64.

### CVE-2021-37231

A stack-buffer-overflow occurs in Atomicparsley 20210124.204813.840499f through APar_readX() in src/util.cpp while parsing a crafted mp4 file because of the missing boundary check.

-----
Scanned versions: nixos-21.05: ad6e733d633.

Cc @pjones

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133947
