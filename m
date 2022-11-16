From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsncd: unstable-2021-10-20 -> unstable-2022-11-14
Date: Wed, 16 Nov 2022 09:48:02 +0000
Message-ID: <201468.c1316704678@nixpkgs.nixlore.dev>
In-Reply-To: <201468@nixpkgs.nixlore.dev>
References: <201468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201468#issuecomment-1316704678
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `cargoSha256` wasn't up to date. Now with the right hash, this builds (and `nixosTests.nscd` still succeeds).

Do you want to add a v6 regression test to the VM test?
