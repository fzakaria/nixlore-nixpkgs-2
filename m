From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 22.05
Date: Tue, 17 May 2022 10:51:03 +0000
Message-ID: <172160.c1128719763@nixpkgs.nixlore.dev>
In-Reply-To: <172160@nixpkgs.nixlore.dev>
References: <172160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172160#issuecomment-1128719763
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[staging-next](https://github.com/NixOS/nixpkgs/pull/172729) merged now.

- [ ] One notable regression is that [gnat bootstrap broke down](https://hydra.nixos.org/build/176567567), probably after pulling maintenance patches into glibc.  I tried some simple stuff like tweaking hardening flags and autoreconf, but it didn't help.  Perhaps some of you will have an idea, ideally in the form of a PR.
