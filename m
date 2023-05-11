From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Fast nixos test eval
Date: Thu, 11 May 2023 16:57:31 +0000
Message-ID: <230523.c1544345873@nixpkgs.nixlore.dev>
In-Reply-To: <230523@nixpkgs.nixlore.dev>
References: <230523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230523#issuecomment-1544345873
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this optimization also works by default on out-of-tree tests that use `nixos-lib.runTest`?

Yeah, just set `node.pkgs = pkgs;`

That reminds me, https://github.com/NixOS/nixpkgs/pull/225313 should use it.
