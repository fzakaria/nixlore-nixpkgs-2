From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq propagate ocamlBuildInputs
Date: Thu, 14 Apr 2022 11:07:23 +0000
Message-ID: <161977.c1099073596@nixpkgs.nixlore.dev>
In-Reply-To: <161977@nixpkgs.nixlore.dev>
References: <161977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161977#issuecomment-1099073596
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That was my guess. Then, I would suggest that:
> 
> 1. We reduce the number of versions that are built by default (8.10-8.15 is already too many).
> 2. We add a way to trigger the build of more versions when we need it (e.g., using a manual event trigger).
> 
> Most nixpkgs PRs do not need to be tested on large ranges of versions because they update package versions for recent package sets only.

I agree with your suggestion... Should we open a dedicated branch on the coq-nix-toolbox side, with more bundles, and reduce the number of bundles of the main branch?
