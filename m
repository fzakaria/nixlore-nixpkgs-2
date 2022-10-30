From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitcoin: broken on aarch64-darwin
Date: Sun, 30 Oct 2022 17:02:50 +0000
Message-ID: <179474.c1296302824@nixpkgs.nixlore.dev>
In-Reply-To: <179474@nixpkgs.nixlore.dev>
References: <179474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179474#issuecomment-1296302824
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still broken [on Hydra](https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/bitcoin.aarch64-darwin) with "Killed: 9". Looks like binaries are not signed before `checkPhase`.
