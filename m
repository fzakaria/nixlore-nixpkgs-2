From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde/frameworks: 5.107.0 -> 5.108.0
Date: Sun, 09 Jul 2023 15:46:46 +0000
Message-ID: <242308.c1627754679@nixpkgs.nixlore.dev>
In-Reply-To: <242308@nixpkgs.nixlore.dev>
References: <242308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242308#issuecomment-1627754679
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this blocked `nixos-unstable` via
```
QML Heading: Binding loop detected for property "verticalAlignment"
```
https://hydra.nixos.org/build/227041597/nixlog/81/tail

EDIT: should be resolved by https://github.com/NixOS/nixpkgs/pull/242495
