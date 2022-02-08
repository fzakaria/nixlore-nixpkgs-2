From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Tue, 08 Feb 2022 15:32:01 +0000
Message-ID: <155108.c1032738053@nixpkgs.nixlore.dev>
In-Reply-To: <155108@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#issuecomment-1032738053
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking the `OfBorg` logs I see errors related to timeouts
```
Certification_Tests/BUG_681_SON/bsim4_681.........passed[sh]      (Time:   6s =   2.62cs +   0vs)
building of '/nix/store/fk1pw94cdmhz0z48bjcphvk9xp9g63q7-xyce-7.4.0.drv' timed out after 3600 seconds
error: build of '/nix/store/fk1pw94cdmhz0z48bjcphvk9xp9g63q7-xyce-7.4.0.drv' failed
```
Is it possible that the error that you reported is also related to a timeout? Compilation as well as running the tests takes a significant amount of time.
