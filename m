From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Rstudio 2023.06.1+524
Date: Fri, 28 Jul 2023 21:23:25 +0000
Message-ID: <245269.c1656348329@nixpkgs.nixlore.dev>
In-Reply-To: <245269@nixpkgs.nixlore.dev>
References: <245269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245269#issuecomment-1656348329
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we need to patch [external-quarto-path](https://github.com/rstudio/rstudio/blob/main/src/cpp/session/session-options.json#L728):
- https://github.com/rstudio/rstudio/blob/main/src/cpp/session/include/session/SessionOptions.gen.hpp#L376
- https://github.com/rstudio/rstudio/blob/main/src/cpp/conf/rsession-dev.conf#L40
- https://github.com/rstudio/rstudio/blob/main/src/cpp/conf/rdesktop-dev.conf#L45
