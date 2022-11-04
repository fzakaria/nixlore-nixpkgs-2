From: "BeneSim" <BeneSim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Photoprism
Date: Fri, 04 Nov 2022 10:05:49 +0000
Message-ID: <96043.c1303205331@nixpkgs.nixlore.dev>
In-Reply-To: <96043@nixpkgs.nixlore.dev>
References: <96043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96043#issuecomment-1303205331
X-GitHub-Login: BeneSim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Misterio77 Unfortunately the latest [commit](https://github.com/NixOS/nixpkgs/pull/170953/commits/7757aef5b01cf01c3e6abbaaf3af134f18c02e18) has rendered the PR unbuildable for me.

I branched of your PR, fixed the issues introduced by the commit, updated to the photoprism version that has been released 2 days ago (221102-905925b4d ) and rebased the PR on a more recent  rev of master (was needed  anyway since the new photoprism version required go 1.19). I also implemented a couple of suggestions by @dotlambda left over in the PR.

https://github.com/NixOS/nixpkgs/compare/master...BeneSim:nixpkgs:photoprism

I'd be willing to take over the PR, you mentioned that you didn't end up using photprism as much. Would be my first contribution to nixpkgs, but I'm interested and willing to contribute ;)

Let me know if that would be okay for you.

Until then, anybody who wants to use  photoprism today with nixpkgs might want to have a look at my branch https://github.com/BeneSim/nixpkgs/tree/photoprism .
