From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/nix-daemon: fix sandbox-paths option"
Date: Mon, 24 May 2021 09:29:42 +0000
Message-ID: <124237.r666560853@nixpkgs.nixlore.dev>
In-Reply-To: <124237@nixpkgs.nixlore.dev>
References: <124237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124237#pullrequestreview-666560853
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This fixes a regression for me.
Before this change, building a derivation would give me `/bin/sh: no such file or directory` errors, and after it, things seem to work as expected.

Thanks for the quick fix and the help debugging it!

Reviewed-by: euank <euank@users.noreply.github.com>
