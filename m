From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.apecs-physics: fix build on darwin
Date: Wed, 23 Dec 2020 21:31:20 +0000
Message-ID: <107395.c750481715@nixpkgs.nixlore.dev>
In-Reply-To: <107395@nixpkgs.nixlore.dev>
References: <107395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107395#issuecomment-750481715
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's a better idea to merge the darwin fix only which can be done right now and I check after the next haskell-update if we have to override `apecs-physics` or can just mark the packages as unbroken?
