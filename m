From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] proj: 8.2.1 -> 9.0.0
Date: Tue, 26 Apr 2022 08:42:08 +0000
Message-ID: <164879.c1109519765@nixpkgs.nixlore.dev>
In-Reply-To: <164879@nixpkgs.nixlore.dev>
References: <164879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164879#issuecomment-1109519765
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even running the test on its own works:
```
uribaghin@Uris-MacBook-Pro> test/cli/testproj /nix/store/ska46hqdipr7c1m7i5l6jgb9pf4xc84d-proj-9.0.0/bin/proj             ~/github/OSGeo/PROJ
============================================
Running test/cli/testproj using /nix/store/ska46hqdipr7c1m7i5l6jgb9pf4xc84d-proj-9.0.0/bin/proj:
============================================
doing tests into file testproj_out, please wait
pj_obj_create: Cannot find proj.db
pj_obj_create: Cannot find proj.db
diff testproj_out with testproj_out.dist
TEST OK
test file testproj_out removed
```
