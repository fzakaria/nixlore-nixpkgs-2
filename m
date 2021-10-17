From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add musl patches
Date: Sun, 17 Oct 2021 12:57:58 +0000
Message-ID: <141980.c945115580@nixpkgs.nixlore.dev>
In-Reply-To: <141980@nixpkgs.nixlore.dev>
References: <141980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141980#issuecomment-945115580
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is excellent work, thank you.  It'll be especially helpful for users relying on static binaries with systemd/udev dependencies.  I'll be more than happy to help maintain it going forward, and as you've noted, it won't create any extra work for systemd/glibc maintainers.  It shouldn't be too much work for Nixpkgs musl users, either, since the patchset is maintained by another project.

A couple of questions:

* Is Yocto the right upstream to use for these?  I thought it was OpenEmbedded: https://cgit.openembedded.org/openembedded-core/tree/meta/recipes-core/systemd/systemd
* What's musl.diff?  Why are the changes in there not taken care of by the OpenEmbedded/Yocto musl patchset?
