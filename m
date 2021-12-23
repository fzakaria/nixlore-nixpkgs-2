From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/mtp: init
Date: Thu, 23 Dec 2021 19:01:56 +0000
Message-ID: <146084.c1000478748@nixpkgs.nixlore.dev>
In-Reply-To: <146084@nixpkgs.nixlore.dev>
References: <146084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146084#issuecomment-1000478748
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @oxalica thanks to the help of @juliosueiras I've managed to use QEMU 6.0.0 by modifying how the test is called in `all-tests.nix`, is it possible you could try bisecting again?

Hmmm, then the test simply passed on latest `nixos-unstable` (81cef6b70fb5d5cdba5a0fef3f714c2dadaf0d6d). But I still cannot get MTP work on KDE. Does it mean it's actually not the issue of gvfs, but somewhere else?
