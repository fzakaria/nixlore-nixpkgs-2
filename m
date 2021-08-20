From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] R: 4.0.4 -> 4.1.0
Date: Fri, 20 Aug 2021 06:12:33 +0000
Message-ID: <127798.c902457833@nixpkgs.nixlore.dev>
In-Reply-To: <127798@nixpkgs.nixlore.dev>
References: <127798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127798#issuecomment-902457833
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#128735 is a simple one that just fixes build issues on a range of packages.
#129746 fixes R_cache, but #128735 also includes a fix for R_cache among other fixes.
 #127790 makes the packaging of R modules more automatic. It has conflicts now, but I am happy to fix them if I know someone will look at it.
 #93883 is an attempt to generalise R packaging in NixOS beyond CRAN and BioConductor. It currently has some unresolved challenges and isn't ready for merging, but  in the discussion @peti suggested adding other maintainers for R might be helpful.

Of these, #128735 is probably the biggest return on investment.
