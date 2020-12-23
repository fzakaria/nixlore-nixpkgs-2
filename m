From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.apecs-physics: fix build on darwin
Date: Wed, 23 Dec 2020 12:30:59 +0000
Message-ID: <107395.c750262974@nixpkgs.nixlore.dev>
In-Reply-To: <107395@nixpkgs.nixlore.dev>
References: <107395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107395#issuecomment-750262974
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @cdepillabout is it alright to just update the pin to 0.4.5 for the next haskell-update like in 9679699?

I *think* this should be okay, but let's confirm with @maralorn.

@maralorn, a short explanation is that `apecs-physics` just had a new version released which partially fixed it here in nixpkgs.  I imagine this will be available next time the stackage-nightly version is bumped. @sternenseemann has directly bumped it in 9679699, and I just wanted to confirm that this won't cause any weird problems next time you and peti bump it during the weekly merge thing?
