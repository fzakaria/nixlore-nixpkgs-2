From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_23.11_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Sat, 14 Oct 2023 16:19:09 +0000
Message-ID: <259040.c1763031349@nixpkgs.nixlore.dev>
In-Reply-To: <259040@nixpkgs.nixlore.dev>
References: <259040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259040#issuecomment-1763031349
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Node.js

Fetchers suffer from [false successes](https://nixos.org/manual/nixpkgs/stable/#chap-pkgs-fetchers-caveats), so I would highly recommend to write automated tests using [invalidateFetcherByDrvHash](https://nixos.org/manual/nixpkgs/stable/#tester-invalidateFetcherByDrvHash).

EDIT: I didn't find them. I've posted this here to raise awareness of the general issue with fetchers, but it seems that in this specific case it wasn't necessary.
