From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hcoord: fix build
Date: Sat, 08 Aug 2020 13:51:50 +0000
Message-ID: <93469.c670931602@nixpkgs.nixlore.dev>
In-Reply-To: <93469@nixpkgs.nixlore.dev>
References: <93469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93469#issuecomment-670931602
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this still suffers from the fixed-output derivation problem, and we still don't want to override the source of the upstream tarball.

> But it would've helped me to see my reasoning stated above being addressed

From your original PR message, it seemed like your reasoning was the following:

> For some reason the build fails when the change is applied with appendPatch

The "for some reason" part doesn't sound like a valid reason not to use `appendPatch`.  If you don't understand why something doesn't work, definitely freel free to ask us for advice how to get it to work.  (A detailed description of what you tried and what error messages you get makes it easier to help you as well!)
