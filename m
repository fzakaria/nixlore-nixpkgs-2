From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_23.11_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Sat, 14 Oct 2023 16:23:57 +0000
Message-ID: <259040.c1763032486@nixpkgs.nixlore.dev>
In-Reply-To: <259040@nixpkgs.nixlore.dev>
References: <259040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259040#issuecomment-1763032486
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fetchers suffer from [false successes](https://nixos.org/manual/nixpkgs/stable/#chap-pkgs-fetchers-caveats), so I would highly recommend to write automated tests using [invalidateFetcherByDrvHash](https://nixos.org/manual/nixpkgs/stable/#tester-invalidateFetcherByDrvHash).

It already has [several tests that use that exact function](https://github.com/NixOS/nixpkgs/blob/493a816d1aa4996bd6a4c72e2b140c558c4bb9ef/pkgs/build-support/node/fetch-npm-deps/default.nix#L26-L114). Do you have specific tests you feel it needs added to these? (Also it might be best to open a new issue to avoid noise on this thread about 23.11)
