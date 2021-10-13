From: "lxwntr" <lxwntr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ventoy-bin version bump to 1.0.54
Date: Wed, 13 Oct 2021 17:51:30 +0000
Message-ID: <141548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141548
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [X] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

https://github.com/NixOS/nixpkgs/pull/138094 seems incomplete/obsolete

###### Project name
`nix search` name: ventoy-bin

current version: 1.0.51
desired version: 1.0.54

###### Notify maintainers

maintainers: @k4leg

###### Note for maintainers

I've updated and tested the new version [here](https://github.com/lxwntr/nixpkgs/commit/58b6a1fa757e5cc0142b852dde9786a39d758627). However, since v1.0.52, there are GUI tools included that depend on GTK2, GTK3 and QT5 (one binary for each toolkit). I've removed them because adding 3 UI toolkits as dependencies to a single package seems a bit overkill and all the functionality of the CLI an Web UI remains the same as v1.0.51.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141548
