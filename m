From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "linux: Init 5.8""
Date: Wed, 12 Aug 2020 11:15:30 +0000
Message-ID: <95162.c672810135@nixpkgs.nixlore.dev>
In-Reply-To: <95162@nixpkgs.nixlore.dev>
References: <95162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95162#issuecomment-672810135
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on latest master (now containing the fix for #95163).

It seems the bump to systemd 245.7 containing the necessary fixes for linux 5.8 wasn't part of the [previous staging next round](https://github.com/NixOS/nixpkgs/pull/94679), so we'd need to wait for the next round (which hasn't opened yet) to have landed in master.

Then, this can be rebased to latest master, and we can run `nixosTests.latestKernel.login`.
