From: "sinanmohd" <sinanmohd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/seatd: init
Date: Thu, 14 Sep 2023 12:24:04 +0000
Message-ID: <251162.c1719348356@nixpkgs.nixlore.dev>
In-Reply-To: <251162@nixpkgs.nixlore.dev>
References: <251162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251162#issuecomment-1719348356
X-GitHub-Login: sinanmohd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! It may just be an issue when using Hyprland in a virtual machine (virtualbox), doesn't seem to pick this up.

yeah definitely. you could try qemu, it has proper hw acceleration, that's what the seatd nix tests are using.
