From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: do not forbid cross-builds from powerpc64le
Date: Wed, 27 Jul 2022 18:34:29 +0000
Message-ID: <181158.c1197214815@nixpkgs.nixlore.dev>
In-Reply-To: <181158@nixpkgs.nixlore.dev>
References: <181158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181158#issuecomment-1197214815
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pkgs/top-level/release*.nix` files are designed only for Hydra.nixos.org right now, so this would introduce jobs in there which it couldn't run and they would accumulate in queue.  Still the list can be overridden on command line and the Hydra's jobset allows configuring that as well, so it certainly could be done without issues (most likely), but it would be a change in the current design.
