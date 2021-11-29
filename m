From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 108: connect-1.105: 1 advisory [9.8]
Date: Mon, 29 Nov 2021 14:35:38 +0000
Message-ID: <147865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147865
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=connect&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=connect+in%3Apath&type=Code)

* [ ] [CVE-2021-40719](https://nvd.nist.gov/vuln/detail/CVE-2021-40719) CVSSv3=9.8 (nixos-unstable)

## CVE details

### CVE-2021-40719

Adobe Connect version 11.2.3 (and earlier) is affected by a Deserialization of Untrusted Data vulnerability to achieve arbitrary method invocation when AMF messages are deserialized on an Adobe Connect server. An attacker can leverage this to execute remote code execution on the server.

-----
Scanned versions: nixos-unstable: 942eb9a335b.

Cc @jcumming

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147865
