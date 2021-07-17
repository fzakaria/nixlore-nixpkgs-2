From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHA: add basic eval checks
Date: Sat, 17 Jul 2021 05:42:28 +0000
Message-ID: <129427.c881834811@nixpkgs.nixlore.dev>
In-Reply-To: <129427@nixpkgs.nixlore.dev>
References: <129427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129427#issuecomment-881834811
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On staging it should probably not use nix from nixpkgs but from a hydra cached version: https://github.com/NixOS/nixpkgs/pull/130425/checks?check_run_id=3091788566

Mhm sees is probably already the case. Is there a way to evaluate what the tarball evaluates without doing a stdenv rebuild?
