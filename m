From: "caryoscelus" <caryoscelus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: official zeronet is abandoned, please patch or replace with active forks
Date: Mon, 16 May 2022 15:38:46 +0000
Message-ID: <173276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173276
X-GitHub-Login: caryoscelus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

even though Nix contains the latest official release of ZeroNet , official version is no longer updated and is becoming harder and harder to use (the most important thing – tor onion-v3 compatibility – can be solved with a patch) . however , we have a couple of more or less active forks (i'm the lead developer/maintainer of https://github.com/zeronet-conservancy/zeronet-conservancy) . i'm not sure what is the process of deprecating and replacing packages with forks , but since none of the forks can be considered official i feel like the best option is to make a package under new name and mark zeronet package as deprecated (suggesting updating to alternative)

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: zeronet
current version: 0.7.1
desired version: zeronet-conservancy and/or zeronetx

###### Notify maintainers

maintainers: @fgaz 

###### Note for maintainers

Please tag this issue in your PR.

PS: i'm not yet Nix user (even though very excited by the distro and planning to switch on my next machine ^_^) , which is why i'm only submitting an issue rather than a PR myself

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173276
