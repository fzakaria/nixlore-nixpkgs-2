From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrootenv: ignore SIGINT while waiting for child
Date: Fri, 14 Aug 2020 10:24:21 +0000
Message-ID: <95360.c674006743@nixpkgs.nixlore.dev>
In-Reply-To: <95360@nixpkgs.nixlore.dev>
References: <95360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95360#issuecomment-674006743
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebase on top of master or unstable, your patch isn't what's causing the mass rebuild and doesn't need to go into staging.

Have you tried whether your use-case works with https://github.com/NixOS/nixpkgs/pull/94442?

Result of `nixpkgs-review` [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:
- houdini

- quartus-prime-lite

- steam-run-native

  53 packages built:
- Sylk

- android-studio

- androidStudioPackages.beta

- androidStudioPackages.canary

- androidStudioPackages.dev

- appimage-run

- arduino-cli

- bitscope.chart

- bitscope.console

- bitscope.display

- bitscope.dso

- bitscope.logic

- bitscope.meter

- bitscope.proto

- bitscope.server

- conda

- deltachat-electron

- devdocs-desktop

- dropbox

- dropbox-cli

- esphome

- fahclient (foldingathome)

- flutter

- flutterPackages.beta

- flutterPackages.dev

- irccloud

- joplin-desktop

- kodiPlugins.steam-launcher

- ledger-live-desktop

- lightworks

- lutris

- lutris-free

- marktext

- mate.caja-dropbox

- minetime

- mist

- notable

- obsidian

- platformio

- plex

- plexamp

- runwayml

- sidequest

- ssb-patchwork

- standardnotes

- station

- steam

- steam-run

- steamcmd

- tusk

- unityhub

- wootility

- zulip
