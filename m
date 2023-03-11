From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDunePackage: fix doc installation
Date: Sat, 11 Mar 2023 03:14:30 +0000
Message-ID: <220592.c1464808315@nixpkgs.nixlore.dev>
In-Reply-To: <220592@nixpkgs.nixlore.dev>
References: <220592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220592#issuecomment-1464808315
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- This makes it possible to depend on `(package PKG-NAME)` for packages with a `doc` section
- As a result, it allows running dune's own tests (which depend on `(package cinaps)`) inside a nix shell
