From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Mon, 26 Sep 2022 11:44:45 +0000
Message-ID: <170215.c1257906694@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1257906694
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had been test-building my system based on the state before the latest rebase. I had 3 build failures which blocked ~800 out of ~2500 derivations, 1 of which might be related to the changes here (because it involved the __vector128 type). I didn't investigate further, preferring to start a build based on the newly-pushed commits, I'll let you know how it turns out.
