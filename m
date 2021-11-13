From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install flutter on osX
Date: Sat, 13 Nov 2021 15:55:46 +0000
Message-ID: <145701.c968090053@nixpkgs.nixlore.dev>
In-Reply-To: <145701@nixpkgs.nixlore.dev>
References: <145701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145701#issuecomment-968090053
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me neither, if you want to add support for darwin, add `"x86_64-darwin"` to the [platform list](https://github.com/NixOS/nixpkgs/blob/e29d818477aa67a4def398e2b510437ecfbd4704/pkgs/development/compilers/flutter/flutter.nix#L168) and build it locally.
