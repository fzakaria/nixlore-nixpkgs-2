From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm_11: 11.0.0rc2 -> 11.0.0rc5
Date: Thu, 01 Oct 2020 13:17:43 +0000
Message-ID: <98594.c702128104@nixpkgs.nixlore.dev>
In-Reply-To: <98594@nixpkgs.nixlore.dev>
References: <98594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98594#issuecomment-702128104
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually just wanted to take a look at llvm11, since it should be out soon :)
nix-review only failed on faustlive (foo-yc20, purePackages.faust), but it uses llvm9 so we are not the reason (the others depend on faustlive).
So this should be good.
