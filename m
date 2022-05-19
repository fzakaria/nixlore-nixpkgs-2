From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: Allow passing curl options with spaces
Date: Thu, 19 May 2022 21:54:13 +0000
Message-ID: <164662.c1132241992@nixpkgs.nixlore.dev>
In-Reply-To: <164662@nixpkgs.nixlore.dev>
References: <164662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164662#issuecomment-1132241992
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you add a test using [`testers.invalidateFetcherByDrvHash`](https://nixos.org/manual/nixpkgs/unstable/#tester-invalidateFetcherByDrvHash)?
The entrypoint for such tests is in `pkgs/test/default.nix`.
