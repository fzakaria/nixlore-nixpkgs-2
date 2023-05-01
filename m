From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] verilog: 11.0 -> 12.0
Date: Mon, 01 May 2023 20:51:18 +0000
Message-ID: <229364.c1530236420@nixpkgs.nixlore.dev>
In-Reply-To: <229364@nixpkgs.nixlore.dev>
References: <229364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229364#issuecomment-1530236420
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` currently fails to build 7 downstream packages:

- glasgow
- glasgow.dist
- openroad
- python310Packages.cocotb
- python310Packages.cocotb.dist
- python311Packages.cocotb
- python311Packages.cocotb.dist

These are verified to be currently broken on master, so I don't believe the version bump introduced regressions. (NB: is there a better way to test this than just manual verification?)
