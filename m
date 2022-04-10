From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Switch ronn to a maintained fork
Date: Sun, 10 Apr 2022 07:28:37 +0000
Message-ID: <168103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168103
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [original ronn](https://github.com/rtomayko/ronn) has long been unmaintained. There is [a fork](https://github.com/apjanke/ronn-ng) that introduces new command-line arguments, that are already being used in the wild (e.g. #168089). We might want to switch our package to that fork like [Alpine and Debian already did](https://repology.org/project/ronn/versions).

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: ronn

current version: 0.7.3
desired version: 0.9.0

###### Notify maintainers

maintainers: @nicknovitski @zimbatm

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/168103
