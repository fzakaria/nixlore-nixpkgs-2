From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdvlk-2021.q2.4 - chrono:995:42: internal compiler error: Segmentation fault
Date: Sat, 12 Jun 2021 21:34:16 +0000
Message-ID: <126663.c860113449@nixpkgs.nixlore.dev>
In-Reply-To: <126663@nixpkgs.nixlore.dev>
References: <126663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126663#issuecomment-860113449
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> internal compiler error: Segmentation fault

This looks weird, I’ll try rebuilding on Monday. Just a guess into the dark, could it be that you were running out of memory? (LLVM is quite large, so this can be a problem, especially when building on a tmpfs)
