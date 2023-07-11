From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bespokesynth: update to latest commit
Date: Tue, 11 Jul 2023 09:25:44 +0000
Message-ID: <242698.c1630473768@nixpkgs.nixlore.dev>
In-Reply-To: <242698@nixpkgs.nixlore.dev>
References: <242698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242698#issuecomment-1630473768
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PowerUser64 Well, I am not sure if nixpkgs is well suited for nightly versions (but great to see that this project is getting much attention). Since the review process can be quite long and energy consuming (we need to test across several systems like MacOs to be sure there is no breakage, find a nix maintainer to merge it, wait for hydra to build it etc…) I would say that adding one release per day, or even one per month for a basic software is too much. Every 3 months is maybe more reasonable, unless a really important bug/security issue is fixed (but you might ask for confirmation to more experienced users, e.g. in matrix or discourse).

If you want to deal with nightly build, I would rather advice you create your own repository (It is what people are doing for instance [emacs](https://github.com/nix-community/emacs-overlay)) and to integrate it into [NUR](https://github.com/nix-community/NUR). You might want to use something like cachix if you want others to be able to use you pre-built binaries.
