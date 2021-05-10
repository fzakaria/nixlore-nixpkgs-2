From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use conditionals for all architecture dependent initrd modules
Date: Mon, 10 May 2021 18:48:24 +0000
Message-ID: <109280.c837134425@nixpkgs.nixlore.dev>
In-Reply-To: <109280@nixpkgs.nixlore.dev>
References: <109280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109280#issuecomment-837134425
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An update to my last comment:

The image builder **does not** do this anymore. The `all-hardware.nix` profile is used instead.

 - https://github.com/NixOS/nixpkgs/blob/37f14fa4d98bce6fe2d6b10ec41c60051c2c4b9c/nixos/modules/profiles/all-hardware.nix#L49-L109

We also do not have the Pi 4 SD image files anymore.
