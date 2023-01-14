From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: disable tests which fail in the sandbox (no uid==1000)
Date: Sat, 14 Jan 2023 05:09:43 +0000
Message-ID: <210111.c1382663666@nixpkgs.nixlore.dev>
In-Reply-To: <210111@nixpkgs.nixlore.dev>
References: <210111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210111#issuecomment-1382663666
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooh, yeah.  From just before that commit to `nix`, which wasn't included until 2.12:

https://github.com/NixOS/nix/blob/40911d7dec75541a400fe8f556d4c70a7f845fac/src/libstore/build/local-derivation-goal.hh#L102
