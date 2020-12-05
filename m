From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update idevicerestore to 1.0.0 (+ required libraries to latest stable releases)
Date: Sat, 05 Dec 2020 18:17:13 +0000
Message-ID: <105846.c739330173@nixpkgs.nixlore.dev>
In-Reply-To: <105846@nixpkgs.nixlore.dev>
References: <105846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105846#issuecomment-739330173
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, sorry for all the noise with the force pushes. But now I:

1. switched all previous date based releases to the proper tags
2. updated usbmuxd (and added darwin support as I did with the other projects previously. ```nix-build default.nix -A usbmuxd``` succeeds.)
3. patched libgpod using postPatch and substituteInPlace

My current problem is that I only have nix set up on macOS and not on my linux server (weird, I know), so I guess I'll have to wait for the linux builds to complete in the CI to figure out how successful the libgpod patch was
