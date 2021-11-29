From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: bootstrap riscv64-linux (Step 1)
Date: Mon, 29 Nov 2021 21:14:36 +0000
Message-ID: <115406.c982028994@nixpkgs.nixlore.dev>
In-Reply-To: <115406@nixpkgs.nixlore.dev>
References: <115406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115406#issuecomment-982028994
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the commit in URL it's customary to use the one that generated the bootstrap, i.e. `9bd3cf0063b80428bd85a286205adab4b6ffcbd6` here.  The rest is probably obvious?

I'd suggest preparing the PR and test that the bootstrap works locally (if you prefetch the files, nix won't attempt download).  Then ping someone who can upload it manually; I'd suggest `@grahamc`.  After upload, perhaps re-test and then merge.
