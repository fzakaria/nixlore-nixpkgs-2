From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ghc 9.2
Date: Mon, 07 Jun 2021 18:14:16 +0000
Message-ID: <124999.c856154277@nixpkgs.nixlore.dev>
In-Reply-To: <124999@nixpkgs.nixlore.dev>
References: <124999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124999#issuecomment-856154277
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think only `withPackages` for binary releases is affected by this which doesn't matter too much. I'd still like to fix this somehow, but it is not really a priority. The `withPackages` wrapper on darwin is broken in some way anyways (<https://github.com/NixOS/nixpkgs/issues/123228>), so I think I'll keep your fix in mind and ideally include it when I get to the bottom of the darwin issues.

If I'm not mistaken, we can merge GHC 9.2 independently of the `withPackages` cleanup, right? That would be my plan, but not sure how soon, I'll get to it since I've got my hands full with GHC 8.10.5 at the moment. Unfortunately we have a strange issue on darwin with 9.2 which I have no idea how to debug so far (<https://github.com/NixOS/nixpkgs/pull/124999#issuecomment-855124346>), guess we should check if anyone else has experienced this so far?
