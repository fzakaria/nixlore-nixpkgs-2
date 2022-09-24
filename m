From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage.nix: revert deletion of gcc.abi="elfv2" from 82ff1f5
Date: Sat, 24 Sep 2022 11:27:22 +0000
Message-ID: <191436.r1119251399@nixpkgs.nixlore.dev>
In-Reply-To: <191436@nixpkgs.nixlore.dev>
References: <191436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191436#pullrequestreview-1119251399
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry for the late reply. Cherry-picked this on my ppc64 machine and tested `pkgsStatic.hello` and `busybox-sandbox-shell` (a static busybox that `nix` depends on) as well as `nixStatic`, LGTM.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
