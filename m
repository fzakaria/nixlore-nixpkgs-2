From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] fetchurl: Support URLs with spaces in them
Date: Mon, 15 Nov 2021 13:22:01 +0000
Message-ID: <146118.c968905416@nixpkgs.nixlore.dev>
In-Reply-To: <146118@nixpkgs.nixlore.dev>
References: <146118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146118#issuecomment-968905416
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - Please add a test case using [`invalidateFetcherByDrvHash`](https://nixos.org/manual/nixpkgs/unstable/#sec-pkgs-invalidateFetcherByDrvHash)
 - This could probably be simplified using structured attrs. Doesn't have to be scoped in afaic, but seems worth considering.
