From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Includes the necessary patches for the build in the 5.10 kernel
Date: Mon, 04 Jan 2021 13:47:58 +0000
Message-ID: <108285.c753984216@nixpkgs.nixlore.dev>
In-Reply-To: <108285@nixpkgs.nixlore.dev>
References: <108285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108285#issuecomment-753984216
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bryanasdev000 

> I am not sure how to test directly from nixpkgs (without changing NIX_PATH) however, after the patch and a nix-build -A virtualbox I managed to build and check the graphical interface of virtualbox (result/bin/VirtualBox).

I think this will not use the patched kernel modules. To update your system using a local nixpkgs checkout you can do `nixos-rebuild -I nixpkgs=/your/checkout/... boot` and then reboot. (This boots your system into nixpkgs unstable, so this might or might not be want you want.)
