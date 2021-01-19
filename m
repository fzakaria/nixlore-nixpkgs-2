From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] [backport: 20.09] darwin (Big Sur): tbd based stdenv
Date: Tue, 19 Jan 2021 17:24:13 +0000
Message-ID: <105799.c762995417@nixpkgs.nixlore.dev>
In-Reply-To: <105799@nixpkgs.nixlore.dev>
References: <105799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105799#issuecomment-762995417
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if any bigsur user wants to help this along, you can run a nixpkgs review of all the channel blockers and a package from most of the toolchains

```
nixpkgs-review pr 105799 \
  --package ripgrep \
  --package python3Packages.requests \
  --package direnv \
  --package vim \
  --package pandoc \
  --package postgresql \
  --package mariadb \
  --package cabal2nix \
  --package openssh \
  --package git \
  --package ruby \
  --package cachix \
  --package gimp \
  --package emacs \
  --package nix \
  --package python \
  --package wireshark \
  --package transmission-gtk
  ```
