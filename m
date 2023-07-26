From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Rstudio 2023.06.1+524
Date: Wed, 26 Jul 2023 07:41:58 +0000
Message-ID: <245269.c1651151034@nixpkgs.nixlore.dev>
In-Reply-To: <245269@nixpkgs.nixlore.dev>
References: <245269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245269#issuecomment-1651151034
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I was able to get the latest release of RStudio to build thanks to @jbedo ’s help, but visual mode wouldn’t work. Here are my steps:

- get the latest yarn.lock file from the quarto-dev repo: https://github.com/quarto-dev/quarto/tree/release/rstudio-cherry-blossom This is because panmirror has been moved to the quarto-dev repo since the latest "cherry-blossom" release of RStudio.
- get the latest `package.json` as well
- generate the yarndeps.nix file using yarn2nix `yarn2nix > yarndeps.nix`

RStudio should now build successfully, start and operate normally, but for Visual Mode. I don’t really know what’s missing. Maybe this could help: https://github.com/rstudio/rstudio/wiki
