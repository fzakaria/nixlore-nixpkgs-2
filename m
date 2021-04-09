From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: init at 2.2.8
Date: Fri, 09 Apr 2021 19:44:46 +0000
Message-ID: <105087.c816927632@nixpkgs.nixlore.dev>
In-Reply-To: <105087@nixpkgs.nixlore.dev>
References: <105087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105087#issuecomment-816927632
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my current solution isn't exactly elegant, but I don't know how else to access `$out` with `substituteAll`
https://github.com/NixOS/nixpkgs/blob/f7751733d651a0eb1e705a1e14ce2e6b8adf2369/pkgs/games/srb2/default.nix#L71
I think using `patchPhase` makes it difficult to properly override patches? but using `prePatchPhase` or `postPatchPhase` wouldn't work for me.

Open to suggestions @SuperSandro2000
