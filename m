From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: 0.14.15 -> 0.15.6
Date: Tue, 19 Jul 2022 03:31:32 +0000
Message-ID: <181329.c1188555344@nixpkgs.nixlore.dev>
In-Reply-To: <181329@nixpkgs.nixlore.dev>
References: <181329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181329#issuecomment-1188555344
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gotcha, that's a bit of a bummer.
I've tried rebuilding locally, but got a different hash mismatch:
```
error: hash mismatch in fixed-output derivation '/nix/store/h5d233rrpi6ri9cykj985sxkamh0v31y-Obsidian-0.15.6-universal.dmg.drv':
         specified: sha256-pRJ7j4aA/aW6HLJbXsQMCTv12Id1GszZixG/ZUsRhYE=
            got:    sha256-gaFNHbyuhCCygNuBQTxmJodX+4ufbuqjmp/NZI5uH4g=
```
Where can one obtain the correct hash? (and the correct format? was expecting to see `specified: 10c5255nbgqiigcwq6kmhzcgafq91k25wnxj3jxabzc0hs7pn4m5  got: ...)
