From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Thu, 14 Apr 2022 06:37:13 +0000
Message-ID: <161788.c1098761021@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1098761021
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the ISOs again. This time I fixed up LUKS, hopefully for good, as now the `nixos` module handles all the `crypto_disk.bin` stuff. I also updated `kpmcore`, which fixes some random segfaults that would happen before.

I'm thinking our next steps should be
- More testing with this version of the ISO. I think we've ironed out most of the major bugs. I added a [list for checking off current issues](https://github.com/NixOS/nixpkgs/pull/161788#:~:text=Fits%20CONTRIBUTING.md.-,Current%20Issues) in the top comment, that way they don't get lost among the other comments, so if there are any issues you find with these new ISOs let me know.
- Once everything looks good, we can check https://github.com/NixOS/nixpkgs/issues/168532 and disable desktop environments not yet ready for general use.
- At some point before merging, we need to transfer [calamares-nixos-extensions](https://github.com/vlinkz/calamares-nixos-extensions) to the NixOS org. @Artturin?
- Once merged, create an issue to track nice-to-have features that we can plan on implementing in the future
