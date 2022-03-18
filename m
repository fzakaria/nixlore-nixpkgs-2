From: "ysangkok" <ysangkok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove unnecessary overrides
Date: Fri, 18 Mar 2022 17:13:53 +0000
Message-ID: <164529.c1072617691@nixpkgs.nixlore.dev>
In-Reply-To: <164529@nixpkgs.nixlore.dev>
References: <164529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164529#issuecomment-1072617691
X-GitHub-Login: ysangkok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn The newest versions of these packages indeed work on GHC 9.2, which I have tested locally with cabal-install. But it seems like the 'base' versions of these aren't the newest, since I see e.g. memory 0.16 in the test failures. So I was thinking of redoing this PR such that it selects the newer versions instead of patching the packages or jailbreaking them (I see this is what is being done with `hashable`). But maybe a better solution would be to update the base versions, since the new versions should work for older GHC's too? I am a bit new to all of this.
