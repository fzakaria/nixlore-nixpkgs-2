From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 5.1.0 -> 5.2.0
Date: Tue, 19 Jan 2021 14:37:38 +0000
Message-ID: <106988.c762881471@nixpkgs.nixlore.dev>
In-Reply-To: <106988@nixpkgs.nixlore.dev>
References: <106988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106988#issuecomment-762881471
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @drewrisinger It might also be a good idea to split the version update from switching the build system, if this is possible.

Not easily possible without patching. I get the following error when I try building without ``ninja`` in the ``configurePhase``, I believe: ``ERROR: Cannot find Ninja``.

Currently in process of doing a full ``nix-review`` on this with merge conflicts fixed. Will update & fix build errors once that finishes. Sorry for the delay, winter holidays & work commitments.
