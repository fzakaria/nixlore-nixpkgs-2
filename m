From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deprecate carnix and cratesIO
Date: Sun, 09 Oct 2022 20:40:56 +0000
Message-ID: <195279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195279
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`carnix` has been archived on [github](https://github.com/nix-community/carnix) and shows up as notf ound on [pijul](https://nest.pijul.com/pmeunier/carnix), the author (@P-E-Meunier) seems to be mostly dormant on github as well.
`carnix` and `crateIO` hasn't seen an update in nixpkgs since 2019 ([carnix.nix](https://github.com/NixOS/nixpkgs/blob/fb48f7749b1da6a7a9f0b177cc0460251df931d3/pkgs/build-support/rust/carnix.nix), [crates-io.nix](https://github.com/NixOS/nixpkgs/blob/fb48f7749b1da6a7a9f0b177cc0460251df931d3/pkgs/build-support/rust/crates-io.nix)), and there have been alternatives that are more maintained.

Related issue: #57235, perhaps we can combine these two into one

~Remaining dependents~ There should be no remaining dependents:
- [x] cargo-download
- [x] toml2nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195279
