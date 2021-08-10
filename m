From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests: unbreak the tested job
Date: Tue, 10 Aug 2021 14:19:42 +0000
Message-ID: <133388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133388
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect it suffices that the channel only blocks on one firefox ESR
test - the one for the default ESR.  I didn't want to have the
information about the default in two places, so either of the tests will
be evaluated twice (but to the same *.drv I hope).

###### Motivation for this change

Hydra evaluations are blocked!

###### Things done
_N/A... this doesn't change hashes._

---
GitHub: https://github.com/NixOS/nixpkgs/pull/133388
base-commit: dc000ffa21636bb2d47ff275657f407c08d33987
