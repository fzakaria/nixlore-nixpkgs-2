From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.HDF5Array: fix build
Date: Fri, 05 Nov 2021 22:59:03 +0000
Message-ID: <144744.c962267857@nixpkgs.nixlore.dev>
In-Reply-To: <144744@nixpkgs.nixlore.dev>
References: <144744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144744#issuecomment-962267857
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the contribution!

This was already fixed in the r-updates branch (https://github.com/NixOS/nixpkgs/commit/74aa5fc758cc1d07069d7e3b302a54c60c139ece#diff-c5bd73865d2247e00b3f9c7114f2a739324a6b69aa6981514ec922f740c25872) and building correctly on hydra https://hydra.nixos.org/eval/1719036?filter=hdf5array&compare=1718935&full=. R-updates is currently staging the R 1.4.2 and BioC 3.14 release and will be merged into master soon.

We are currently formalising and documenting the staging process at #141229. In future please merge bugfixes into r-updates as that branch is checked by hydra and regularly merged into master.
