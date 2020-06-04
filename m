From: "DubKoldun" <DubKoldun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Typora package (link) broken.
Date: Thu, 04 Jun 2020 14:03:43 +0000
Message-ID: <89482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89482
X-GitHub-Login: DubKoldun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Current version 0.9.73 is broken (download link at least). 

**To Reproduce**
Steps to reproduce the behaviour:
1. niv-env -i typora 
2. ...
3. ...

**Expected behaviour**
Typora installed successfully.

**Screenshots**
![problem](https://user-images.githubusercontent.com/34633910/83765313-ae18aa00-a683-11ea-92ab-e1c6534a8d8b.png)


**Additional context**
https://github.com/NixOS/nixpkgs/issues/76249#issuecomment-636187665
Maybe we should replace the deb package:
https://www.typora.io/linux/typora_${version}_amd64.deb
by
https://typora.io/linux/Typora-linux-x64.tar.gz

**Notify maintainers**
@jensbin 

**Metadata**
`  /nix/store/5k0id2x2sqj9k7kb9f1jzf382mpn6b2r-nix-info
copying path '/nix/store/5k0id2x2sqj9k7kb9f1jzf382mpn6b2r-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.116, NixOS, 19.09.2503.2efedf8fc74 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2503.2efedf8fc74"`
 - channels(vutaliy): `"home-manager, nixos-20.09pre228204.467ce5a9f45, nixpkgs-20.09pre228333.1ae28ebfdb7"`
 - nixpkgs: `/home/vutaliy/.nix-defexpr/channels/nixpkgs` `

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89482
