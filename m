From: "palfrey" <palfrey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Buildstream (1 and 2)
Date: Tue, 03 Jun 2025 11:03:56 +0000
Message-ID: <248000.c2934704963@nixpkgs.nixlore.dev>
In-Reply-To: <248000@nixpkgs.nixlore.dev>
References: <248000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248000#issuecomment-2934704963
X-GitHub-Login: palfrey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to run buildstream at the moment gets you `Error instantiating artifact cache: Did not find "buildbox-casd" in PATH`. I had [a buildstream config that included `pkgs.buildbox` in it's `dependencies`](https://github.com/TraceMachina/nativelink/blob/d319fdae798bc4cfbdce2fcf051b7d1b878644d4/tools/buildstream/bst.nix), not `build-inputs` like https://github.com/nixos/nixpkgs/blob/795f16021c135de737825dceebd65cd44a37a7c6/pkgs/by-name/bu/buildstream/package.nix does and that seemed to resolve the problem.
