From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.github: Loosen version bounds at 0.26
Date: Sat, 27 Mar 2021 23:45:55 +0000
Message-ID: <117853.c808818620@nixpkgs.nixlore.dev>
In-Reply-To: <117853@nixpkgs.nixlore.dev>
References: <117853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117853#issuecomment-808818620
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot, that fixes the build indeed!

Could you please rebase against the `haskell-updates` branch and change the target branch of this PR as well? We usually accumulate all Haskell-related changes and fixes into that branch and then stabilize and merge them together into `master`. The next PR to be merged is #116965 (it got delayed due to the OpenSSL update).

@cdepillabout Since you are maintainer for `spago` in `haskellPackages`: Do you think `spago` should get a fix on `master` as well? We did break quite significant packages in the last merge unfortunately — we've already ported fixes for `niv` and `darcs` to `master` in the last week…
