From: "jankaifer" <jankaifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsa-udev-rules: fix compatibility with new Oryx
Date: Sat, 01 Oct 2022 15:12:57 +0000
Message-ID: <193912.c1264394273@nixpkgs.nixlore.dev>
In-Reply-To: <193912@nixpkgs.nixlore.dev>
References: <193912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193912#issuecomment-1264394273
X-GitHub-Login: jankaifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to verify that this works.
`nix-build -A zsa-udev-rules` will generate the correct udev rule. And when I rebuild my system with `sudo nixos-rebuild switch -I "nixpkgs$HOME/Projects/nixpkgs"` it will not work with my keyboard.

When I added the same udev rules in `udev.extraRules` it worked (my current setup): https://gitlab.com/JanKaifer/nixos/-/blob/main/nixos/configuration.nix#L52-75.

Do you know what might be wrong @davidak?
