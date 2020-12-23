From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a nixpkgs-unstable-darwin channel
Date: Wed, 23 Dec 2020 12:54:56 +0000
Message-ID: <107466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107466
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, there is a single `nixpkgs-unstable` channel for both Linux and Darwin.

This poses an issue when there is a huge amount of rebuilds as we either have to make Linux users wait for the (generally slower) Darwin builders or risk causing local builds on Darwin users' machines.

It'd be nice if we had a nixpkgs-unstable-darwin which only waits for Darwin jobs and a nixpkgs-unstable channel which only waits for Linux ones instead. This new Darwin channel should probably also become the default channel for new Darwin installations.

Stable channels already have such Darwin-specific channels (e.g. https://channels.nixos.org/?prefix=nixpkgs-20.09-darwin/).

cc @vcunat @NixOS/channel-updaters @NixOS/infra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107466
