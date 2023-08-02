From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Rstudio 2023.06.1+524
Date: Wed, 02 Aug 2023 22:16:18 +0000
Message-ID: <245269.c1663045036@nixpkgs.nixlore.dev>
In-Reply-To: <245269@nixpkgs.nixlore.dev>
References: <245269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245269#issuecomment-1663045036
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally a little progress. The Quarto CLI error at the bottom of the RStudio window is finally resolved thanks to giving the full path to pandoc in RSTUDIO_DEPENDENCIES_PANDOC_DIR. RMarkdown continues to fail on the same error. I suspect its another path issue or I'm missing a spot to patch.
