From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update Janet from 1.16.1 -> 1.19.2
Date: Sun, 12 Dec 2021 12:39:43 +0000
Message-ID: <150415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150415
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Janet is pretty outdated in Nixpkgs right now. I tried updating to `1.19.2` but got the below error on my M1 Darwin machine:
```
Summary of Failures:

11/11 test/suite0009.janet TIMEOUT        30.01s   killed by signal 15 SIGTERM
```
It passes **on the same machine** when cloning the repo and running `make test` and the derivation can be built on my NixOS machine.

- `nix-build` M1: 🔴
- `nix-build` NixOS: 🟢
- `make test` M1: 🟢

I asked for some help on Gitter but I thought I'd open an issue in the meantime so we can combine forces. I know absolutely zero whatsoever about Janet the project and Janet the language, yet.

**Janet no longer includes JPM** so we'll have to add it separately. Maybe do it in the same PR so there's no period where users of Nixpkgs are left without `jpm`.

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: `janet` or `Janet programming language`

current version: `1.16.1`
desired version: `1.19.2`

###### Notify maintainers
maintainers: @peterhoeg @andrewchambers

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150415
