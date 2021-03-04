From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Thu, 04 Mar 2021 22:49:46 +0000
Message-ID: <98734.c791003709@nixpkgs.nixlore.dev>
In-Reply-To: <98734@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#issuecomment-791003709
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on `master`, I had to:
1. disable `pyScss`'s `checkPhase`.
2. patch `setup.cfg` to relax versions of some dependencies.
3. replace `stdenv.lib` by `lib`.
