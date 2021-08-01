From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vbox-image: add new option to set free space in image
Date: Sun, 01 Aug 2021 13:13:42 +0000
Message-ID: <131312.c890518641@nixpkgs.nixlore.dev>
In-Reply-To: <131312@nixpkgs.nixlore.dev>
References: <131312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131312#issuecomment-890518641
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somebody should test this before merging, because this doesn't work..

```
$ nix-build nixos/release.nix -A ova.x86_64-linux
error: cannot coerce an integer to a string, at /home/infinisil/src/nixpkgs/nixos/lib/make-disk-image.nix:258:34
(use '--show-trace' to show detailed location information)
```
