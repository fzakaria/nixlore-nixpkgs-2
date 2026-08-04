From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] `__structuredAttrs` TODOs and FIXMEs
Date: Tue, 04 Aug 2026 16:59:25 +0000
Message-ID: <205690.c5182164324@nixpkgs.nixlore.dev>
In-Reply-To: <205690@nixpkgs.nixlore.dev>
References: <205690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-5182164324
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SandaruKasa Ah, neat! I hope you don't mind me moving forward on this (and taking some inspiration from your branch). I've [also reached `hello` now](https://github.com/SFrijters/nixpkgs/tree/lowlevel-structuredattrs-phase3), now moving on to the `stdenv` tests and such. I'm currently testing with additional conditions in `pkgs/stdenv/generic/setup.sh` to fail the build if strictDeps or structuredAttrs are not enabled, so let's see how many breakages remain with that.
