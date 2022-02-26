From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add cardano-wallet
Date: Sat, 26 Feb 2022 09:27:06 +0000
Message-ID: <161723.r894213077@nixpkgs.nixlore.dev>
In-Reply-To: <161723@nixpkgs.nixlore.dev>
References: <161723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161723#pullrequestreview-894213077
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if the general fixes were documented (linking upstream issues etc.) and commited separately, so we can cherry-pick that on the branch already.

Also, I'm sceptical about the overall change: It adds a lot of code and looks to be a huge maintenance burden no one (to my knowledge) in the Haskell team wants to bear. Since it already requires a non-default compiler version and a bunch of package downgrades, we are looking at maintaining a completely separate haskell package set.
