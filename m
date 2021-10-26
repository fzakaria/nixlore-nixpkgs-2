From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 107: bento4-1.6.0-637: 1 advisory [8.8]
Date: Tue, 26 Oct 2021 11:56:17 +0000
Message-ID: <142952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142952
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=bento4&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=bento4+in%3Apath&type=Code)

* [ ] [CVE-2021-32265](https://nvd.nist.gov/vuln/detail/CVE-2021-32265) CVSSv3=8.8 (nixos-21.05)

## CVE details

### CVE-2021-32265

An issue was discovered in Bento4 through v1.6.0-637. A global-buffer-overflow exists in the function AP4_MemoryByteStream::WritePartial() located in Ap4ByteStream.cpp. It allows an attacker to cause code execution or information disclosure.

-----
Scanned versions: nixos-21.05: 3b1789322fc.

Cc @makefu

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142952
