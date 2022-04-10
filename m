From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: patch certificate CN verification
Date: Sun, 10 Apr 2022 07:10:03 +0000
Message-ID: <167993.c1094201022@nixpkgs.nixlore.dev>
In-Reply-To: <167993@nixpkgs.nixlore.dev>
References: <167993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167993#issuecomment-1094201022
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I read a little bit about `staging` and `staging-next` but I'm still not sure I fully grasped the consequences of choosing one over the other.. Anyway, for now, I changed this PR to target `staging`.

Perfect. Targeting `staging` is the right branch for fixes which will cause mass-rebuilds (as seen by the labels...More than 5000 rebuilds for linux alone). 

I tested the fix with `nix build github:NixOS/nixpkgs/pull/167993/head#python3Packages.pycurl` as well :+1: 

@SuperSandro2000 I think it can be merged
