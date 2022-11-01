From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitcoin: broken on aarch64-darwin
Date: Tue, 01 Nov 2022 10:18:06 +0000
Message-ID: <179474.c1298313713@nixpkgs.nixlore.dev>
In-Reply-To: <179474@nixpkgs.nixlore.dev>
References: <179474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179474#issuecomment-1298313713
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still broken [on Hydra](https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/bitcoin.aarch64-darwin) with "Killed: 9". Looks like binaries are not signed before `checkPhase`.

As can be seen here, the issue is intermittent and does not appear all the time: https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/bitcoin.aarch64-darwin

This makes it harder to debug.
