From: "syncom" <syncom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Use fixed-order mcopy instead of file globbing
Date: Thu, 20 May 2021 20:18:09 +0000
Message-ID: <119657.c845448529@nixpkgs.nixlore.dev>
In-Reply-To: <119657@nixpkgs.nixlore.dev>
References: <119657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119657#issuecomment-845448529
X-GitHub-Login: syncom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I got after trying the [updated steps](https://github.com/syncom/custom_nixos_iso/blob/71d94dcc0118c0b536e2c152f94e7647a689827d/README.md) using the latest commit in this PR, on three different Ubuntu machines and one NixOS VM.

```
$ sha256sum $(readlink -f result)/iso/nixos-21.05pre-git-x86_64-linux.iso
10b295f5126f990133cd97879d59c75354a8b86c912c77d0475c9c3ce8287ef8  /nix/store/avs706g4s16c7x0m3c2z99ix6l6v1l6a-nixos-21.05pre-git-x86_64-linux.iso/iso/nixos-21.05pre-git-x86_64-linux.iso
```
