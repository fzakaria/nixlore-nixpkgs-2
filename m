From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pillow: add some reverse dependencies to passthru.tests
Date: Mon, 07 Mar 2022 18:30:07 +0000
Message-ID: <159637.c1060998508@nixpkgs.nixlore.dev>
In-Reply-To: <159637@nixpkgs.nixlore.dev>
References: <159637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159637#issuecomment-1060998508
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` has a slightly irritating quirk in that it can't handle attrsets of derivations specified in its `-p` parameters. I tend to `cd nixpkgs` from the resulting shell and `nix-build` the `tests` attribute from there.
