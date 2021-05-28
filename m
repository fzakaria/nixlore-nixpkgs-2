From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.nvfetcher: add to top-level
Date: Fri, 28 May 2021 08:09:17 +0000
Message-ID: <124719.c850235853@nixpkgs.nixlore.dev>
In-Reply-To: <124719@nixpkgs.nixlore.dev>
References: <124719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124719#issuecomment-850235853
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question: We lately had a trend to move overrides which actually fix packages move into configuration-common.nix. I think that would have been better in this context, too. (Concretely: Have only the justStaticExecutable on the top-level.)
Do we want to continue that? Or are there reasons to keep overrides like this only on the top-level?
