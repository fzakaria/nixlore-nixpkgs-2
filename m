From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-format: build using hspec-tasty 1.1.6, hspec-golden 0.1.0.3
Date: Thu, 07 Apr 2022 16:33:28 +0000
Message-ID: <167642.c1091962183@nixpkgs.nixlore.dev>
In-Reply-To: <167642@nixpkgs.nixlore.dev>
References: <167642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167642#issuecomment-1091962183
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am honestly questioning if it’s worth it to jump through so many hoops just to get the tests of one package working. I probably would have suggested simply disabling the checks.

Otherwise I’d say this is probably okay. A comment in the yaml file for which version of elm-format this is for, would be helpful to know when the override is obsolete or a comment at the usage side with a reminder to remove the extrapackage once it’s unneeded again.

One issue here is that we only test elmPackages.elm on the haskell-updates branch. None of the other mentioned packages here. So we will not notice if we break any of them.
