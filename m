From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: add aarch64-darwin as a supportedSystem
Date: Mon, 31 May 2021 09:46:57 +0000
Message-ID: <124887.c851368371@nixpkgs.nixlore.dev>
In-Reply-To: <124887@nixpkgs.nixlore.dev>
References: <124887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124887#issuecomment-851368371
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it doesn't block the channel if any of them fail

Unexpected consequence: the channel-blocking [`tarball` job](https://hydra.nixos.org/job/nixpkgs/trunk/tarball) started (in one phase) checking evaluation also on aarch64-darwin thanks to this PR... and for now it's failing.  But perhaps we can afford to keep that fixed already.

EDIT: to be clear, this comment is unrelated to any 21.05 stuff.
