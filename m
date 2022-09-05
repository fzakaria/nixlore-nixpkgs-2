From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use of $NIX_BUILD_TOP considered harmful
Date: Mon, 05 Sep 2022 12:03:27 +0000
Message-ID: <189691.c1236912963@nixpkgs.nixlore.dev>
In-Reply-To: <189691@nixpkgs.nixlore.dev>
References: <189691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189691#issuecomment-1236912963
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should be able to debug builds in the real sandbox or a _good_ approximation of it.
We should accept that `nix-shell` has ossified and needs a replacement not just for its role as "dev shell" but also for its role as build debugging shell.

Nonetheless, it's good for Nixpkgs to try to be compatible with usage in dev shells.
