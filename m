From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Rstudio 2023.06.1+524
Date: Wed, 26 Jul 2023 21:07:43 +0000
Message-ID: <245269.c1652496662@nixpkgs.nixlore.dev>
In-Reply-To: <245269@nixpkgs.nixlore.dev>
References: <245269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245269#issuecomment-1652496662
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![rstudio](https://github.com/NixOS/nixpkgs/assets/16027994/174e82db-0887-4cec-909b-a1d0a004b15d)
Here's where I'm stuck. I tried enabling quarto in the build, and it looks like RStudio wants a particular version. Opening a markdown error triggers another version complaint about the specific rmarkdown package version. Neither seems reasonable because both quarto-cli and rmarkdown in nixpkgs are recent versions.
