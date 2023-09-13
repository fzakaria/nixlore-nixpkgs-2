From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nitrokey-app2: init at 2.1.2
Date: Wed, 13 Sep 2023 15:55:33 +0000
Message-ID: <254924.c1717903806@nixpkgs.nixlore.dev>
In-Reply-To: <254924@nixpkgs.nixlore.dev>
References: <254924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254924#issuecomment-1717903806
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI #243049

Oh woops, my bad. I didn't even check! ...  What's the general recourse here? I'll happily close my PR. Perhaps we can get the ball rolling with the other one again? it seems like it actually works too! :)

@999eagle wdyt? do you have the time & motivation for it? I'd really like to get this into nixpkgs asap. :)

> pynitrokey is already packaged

Yep! :) and to my knowledge I could've just used that as a dependency instead but I was told in the python matrix room to make an explicit package just for it. I'm not really sure that's the best approach either given the code duplication & extra maintenance, but if it functionally does the same then I'd love to switch back to using the already-packaged pynitrokey :) If there _is_ a difference when including derivations from `buildPythonApplication` and `buildPythonPackage`, then perhaps we could figure out some way to essentially package them together.
