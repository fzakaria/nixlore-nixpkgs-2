From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Rstudio 2023.06.1+524
Date: Fri, 28 Jul 2023 05:25:10 +0000
Message-ID: <245269.c1655041180@nixpkgs.nixlore.dev>
In-Reply-To: <245269@nixpkgs.nixlore.dev>
References: <245269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245269#issuecomment-1655041180
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jgutman, we maintain a version of RStudio in nixpkgs and are trying to update to the latest version with quarto enabled in the build. Similar to the SUSE thread mentioned above, nix provides its own quarto and builds without network access. I tried patching the quarto path, but RStudio is still complaining as in the screenshot. Could you offer any tips on what I've missed? Pandoc has been working fine up to now, but I was hoping to update to quarto here. Thank you!
