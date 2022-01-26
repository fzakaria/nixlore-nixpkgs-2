From: "puppe" <puppe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid regular expression breaks kresd NixOS module
Date: Wed, 26 Jan 2022 15:51:19 +0000
Message-ID: <156861.c1022332939@nixpkgs.nixlore.dev>
In-Reply-To: <156861@nixpkgs.nixlore.dev>
References: <156861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156861#issuecomment-1022332939
X-GitHub-Login: puppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just my curiosity: you don't use the code to **run** kresd on a darwin, right? (just to evaluate a NixOS system)

The Nix expressions are evaluated on my Macbook (aarch64-darwin), and then the derivations are built on a NixOS host (x86_64-linux). See https://nixos.org/manual/nix/stable/advanced-topics/distributed-builds.html and https://nixos.wiki/wiki/Distributed_build for details.

**Edit**: Yes, I evaluate the kresd module for a NixOS system.
