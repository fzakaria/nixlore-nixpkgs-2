From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: oraclejdk8: request bump, 8u261 -> 8u271
Date: Fri, 08 Jan 2021 20:42:40 +0000
Message-ID: <108810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108810
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd do this bump myself, but it seems that the "ARM 64 Hard Float ABI" tarball for aarch64 is [no longer provided by upstream](https://www.oracle.com/java/technologies/javase/javase-jdk8-downloads.html), and I don't have access to an aarch64 machine to play around with to see how to make things work on that platform with a different tarball.

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: nixpkgs.oraclejdk8

current version: 8u261
desired version: 8u271

###### Notify maintainers

maintainers: None. Pinging @Ma27, who last bumped the version.

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108810
