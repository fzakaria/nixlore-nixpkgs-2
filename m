From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openjdk*: out-of-date, openjfk*: change `openjfk` to long-term support upstream
Date: Wed, 07 Dec 2022 14:24:23 +0000
Message-ID: <204997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204997
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our `openjdk` derivations are out-of-date. We probably also should drop EOL versions like `openjdk{12,13,14,15,16,18}`.

For `openjfx`, we need to switch for the LTS branches, e.g.: for `openjfx11` we have https://github.com/openjdk/jfx11u.

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name:

current version: openjdk8-322ga, openjdk11-11.0.15+10/openjfx-11.0.11+1, openjdk-17.0.5+8/openjfx-17.0.0.1+1
desired version: openjdk8-352-b08, openjdk11-11.0.17+8/openjfx-11.0.18+0, openjdk-17.0.5+8*/openjfx-17.0.6+2

*: up-to-date.

Getting the values https://adoptium.net/, but maybe we want to follow some other upstream to know what is considered an up-to-date versions.

Also, only listing the LTS releases there, so non-LTS releases may also be out-of-date.

###### Notify maintainers

maintainers: @abbradar @asbachb @edwtjo.

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204997
