From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl_1_1 mark as insecure/remove before 23.05 branchoff
Date: Fri, 12 May 2023 17:38:20 +0000
Message-ID: <210452.c1546073340@nixpkgs.nixlore.dev>
In-Reply-To: <210452@nixpkgs.nixlore.dev>
References: <210452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210452#issuecomment-1546073340
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is certainly a tough spot. We're leaving behind packages every once in a while in the EOL treadmill. For now, you can certainly rely on `allowInsecurePredicate`. If you can't fix it and the upstream won't, then we'll have to remove the package at some point down the road.

We'll keep `openssl_1_1` available throughout the 23.05 release cycle, but we cannot guarantee security support, and will therefore remove it from nixpkgs/master come September.
