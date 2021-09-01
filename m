From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [DRAFT] Add librewolf
Date: Wed, 01 Sep 2021 23:21:46 +0000
Message-ID: <136343.c910887233@nixpkgs.nixlore.dev>
In-Reply-To: <136343@nixpkgs.nixlore.dev>
References: <136343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136343#issuecomment-910887233
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After applying a patch found on the AUR this all builds fine locally now - however, somehow pocket is still enabled. I've triply confirmed that the patch that disables it is applied correctly, so I'm unsure how this can happen. I'll need to dig further into this.

Of course, the `readDir` hacks don't actually work in CI - ofborg quite happily informs me of this with every push.
