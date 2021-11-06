From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-aggregator: 1.8.1 -> 2.10, fix build
Date: Sat, 06 Nov 2021 05:01:11 +0000
Message-ID: <144808.c962395486@nixpkgs.nixlore.dev>
In-Reply-To: <144808@nixpkgs.nixlore.dev>
References: <144808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144808#issuecomment-962395486
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, something is definitely wrong with my setup here - or a bug in nix. The second the file is dirty it fails with that error. What I change seems to have no impact thinking

Probably not a bug in nix, but one difference that we have when building with `nixpkgs-review` vs `nix-build` is that on `nix-build` we are on a git repository (that is, nixpkgs), while `nixpkgs-review` we are on a non git repository.

So maybe this is the issue.
