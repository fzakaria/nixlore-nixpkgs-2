From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 104: go-1.15.13: 1 advisory [6.5]
Date: Fri, 30 Jul 2021 19:27:26 +0000
Message-ID: <132122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132122
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=go&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=go+in%3Apath&type=Code)

* [ ] [CVE-2021-34558](https://nvd.nist.gov/vuln/detail/CVE-2021-34558) CVSSv3=6.5 (nixos-unstable)

## CVE details

### CVE-2021-34558

The crypto/tls package of Go through 1.16.5 does not properly assert that the type of public key in an X.509 certificate matches the expected type when doing a RSA based key exchange, allowing a malicious TLS server to cause a TLS client to panic.

-----
Scanned versions: nixos-unstable: 1905f5f2e55.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/132122
