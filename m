From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11: refactor XKB options into a single attrset
Date: Thu, 12 Oct 2023 21:16:09 +0000
Message-ID: <259891.c1760376632@nixpkgs.nixlore.dev>
In-Reply-To: <259891@nixpkgs.nixlore.dev>
References: <259891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259891#issuecomment-1760376632
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like nixosTests.xfce no longer evals after this PR with `` error: The option `nodes.machine.services.xserver.xkb' is used but not defined. ``.

I don't know what to do with this failure. Where is the test code? Presumably it's not in nixpkgs, or it would've failed when building and testing the PR.
