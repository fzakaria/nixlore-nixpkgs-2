From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.evalModules: Add extendModules and type to result
Date: Mon, 01 Nov 2021 09:29:24 +0000
Message-ID: <143207.c956073169@nixpkgs.nixlore.dev>
In-Reply-To: <143207@nixpkgs.nixlore.dev>
References: <143207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143207#issuecomment-956073169
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering that the design is already the result of discussion with @Infinisil and I've validated the design in three use cases and I've reduced the potential impact to near zero by reverting the specialisations commit, I will go ahead and merge this in order not to stall progress. Limited existence/availability of maintainers for this very specific code was also a factor of consideration. I'll be happy to receive feedback after the merge and I am available (and capable) to resolve any issues if they do happen to arise. I don't merge my own PRs lightly.
