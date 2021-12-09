From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage cannot cross-compile anymore
Date: Thu, 09 Dec 2021 03:42:22 +0000
Message-ID: <149593.c989480951@nixpkgs.nixlore.dev>
In-Reply-To: <149593@nixpkgs.nixlore.dev>
References: <149593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149593#issuecomment-989480951
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It depends what you mean by cross-compiling. 

With the repro ``nix-build -A pkgsCross.mingwW64.rink`` it means having a different ``stdenv.hostPlatform`` and ``stdenv.targetPlatform`` I believe.
