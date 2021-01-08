From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tortoisehg is out-of-date
Date: Fri, 08 Jan 2021 01:37:31 +0000
Message-ID: <108740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108740
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tortoisehg 5.2.1 does not exist. The URL is dead and there is no authoritative "5.2.1" tarball listed anywhere. This package was upgraded to an unreleased version because of the python2 to 3 work 7063f6f29ac310a62fc20bc4bc1b37117f3d0fa5 by @Mic92 . We can upgrade to 5.6 which mirrors the version of mercurial in master or 5.4.2 for nixos-20.09. Will verify locally for 5.4.2 on nixos-20.09

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: tortoisehg , nixpkgs.tortoisehg

current version: 5.2.1
desired version: 5.6, 5.4.2

###### Notify maintainers

maintainers: @danbst

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108740
