From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Assorted python updates related to python310
Date: Tue, 01 Feb 2022 15:18:20 +0000
Message-ID: <154197.c1026957428@nixpkgs.nixlore.dev>
In-Reply-To: <154197@nixpkgs.nixlore.dev>
References: <154197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154197#issuecomment-1026957428
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wd15: Can you share any build failure logs? All of the updated packages build here on this PR for me (` nix build -f . python310Packages.catalogue python310Packages.h5py python310Packages.imagecodecs-lite python310Packages.mpi4py python310Packages.sfepy  python39Packages.catalogue python39Packages.h5py python39Packages.imagecodecs-lite python39Packages.mpi4py python39Packages.sfepy --keep-going`), but it looks like they didn't for you.
