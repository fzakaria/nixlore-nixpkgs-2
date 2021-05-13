From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: mark linux-only packages
Date: Thu, 13 May 2021 12:39:38 +0000
Message-ID: <122806.c840528348@nixpkgs.nixlore.dev>
In-Reply-To: <122806@nixpkgs.nixlore.dev>
References: <122806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122806#issuecomment-840528348
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I agree with @maralorn here.

If this is just a temporary fix, then it doesn't really matter how we do it for the 21.05 release.

However, in the long run, I'd like to go with a solution that is automatable (well, really, just some solution that makes us do minimal work).  Up until now, most of our automatable solutions have been based on yaml files.

@sternenseemann Do you have some sort of long-term vision for how platform-related stuff should work in the Haskell infrastructure?  I guess I'm mainly interested in what exactly the three of us will have to do for this.  I don't personally want to deal with problems on multiple platforms more than my current level of almost-completely-ignoring-it.  (Although don't get me wrong, I do like our current approach of trying to push more of the burden on drive-by-contributors.)
