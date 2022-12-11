From: "trivialfis" <trivialfis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: 1.5.2 -> 1.7.2
Date: Sun, 11 Dec 2022 19:10:40 +0000
Message-ID: <184874.c1345632949@nixpkgs.nixlore.dev>
In-Reply-To: <184874@nixpkgs.nixlore.dev>
References: <184874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184874#issuecomment-1345632949
X-GitHub-Login: trivialfis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @bcdarwin , thank you for working on this. Indeed, the requirement of downloading data is problematic for nix environment. But can we at least run the `test_basic.py`, which should finish in no time. In the meanwhile, I will try to make XGBoost rely less on fetched data for tests, or at least isolate them whenever appropriate.
