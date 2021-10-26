From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 107: go-1.15.15: 1 advisory [9.8]
Date: Tue, 26 Oct 2021 12:03:25 +0000
Message-ID: <142972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142972
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=go&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=go+in%3Apath&type=Code)

* [ ] [CVE-2021-38297](https://nvd.nist.gov/vuln/detail/CVE-2021-38297) CVSSv3=9.8 (nixos-21.05, nixos-unstable)

## CVE details

### CVE-2021-38297

Go before 1.16.9 and 1.17.x before 1.17.2 has a Buffer Overflow via large arguments in a function invocation from a WASM module, when GOARCH=wasm GOOS=js is used.

-----
Scanned versions: nixos-21.05: 3b1789322fc; nixos-unstable: 34ad3ffe08a.

Cc @Frostman
Cc @c00w
Cc @cstrahan
Cc @kalbasit
Cc @mdlayher
Cc @mic92
Cc @orivej
Cc @rvolosatovs
Cc @zowoq

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142972
