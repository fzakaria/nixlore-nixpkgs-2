From: "permezel" <permezel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xen does not build on EFI systems, deprecated checks being performed
Date: Sun, 05 Nov 2023 05:36:36 +0000
Message-ID: <127404.c1793643859@nixpkgs.nixlore.dev>
In-Reply-To: <127404@nixpkgs.nixlore.dev>
References: <127404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127404#issuecomment-1793643859
X-GitHub-Login: permezel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was not.  Am now.  Makes no difference.  The `/boot/*` infrastructure is not being deployed.  In particular, the `/nix/store/*-xen-4.15.1/boot/*` is not being installed.  Need to boot Xen first, then load the dom0 kernel.
I'm sort of interested in getting to the bottom of this (ie: getting it to work) but there is so much other stuff to learn / play with / ...
