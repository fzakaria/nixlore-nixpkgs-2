From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulnerability roundup 106: libgcrypt-1.9.3: 1 advisory [5.9]
Date: Mon, 20 Sep 2021 13:21:29 +0000
Message-ID: <138680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138680
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[search](https://search.nix.gsc.io/?q=libgcrypt&i=fosho&repos=NixOS-nixpkgs), [files](https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=libgcrypt+in%3Apath&type=Code)

* [ ] [CVE-2021-40528](https://nvd.nist.gov/vuln/detail/CVE-2021-40528) CVSSv3=5.9 (nixos-unstable)

## CVE details

### CVE-2021-40528

The ElGamal implementation in Libgcrypt before 1.9.4 allows plaintext recovery because, during interaction between two cryptographic libraries, a certain dangerous combination of the prime defined by the receiver's public key, the generator defined by the receiver's public key, and the sender's ephemeral exponents can lead to a cross-configuration attack against OpenPGP.

-----
Scanned versions: nixos-unstable: bc9b956714e.

Cc @vrthra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138680
