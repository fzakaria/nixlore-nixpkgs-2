From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package LibreWolf
Date: Tue, 31 Aug 2021 23:41:23 +0000
Message-ID: <94918.c909733013@nixpkgs.nixlore.dev>
In-Reply-To: <94918@nixpkgs.nixlore.dev>
References: <94918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94918#issuecomment-909733013
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also made a stab at this in #136343, this time using the existing Firefox packaging infrastructure - I don't think a `mkGeckoDerivation` is really necessary for this, librewolf is actually just a few patches on top of latest Firefox, this can already be done easily with the existing infrastructure. The wrapper is more complex, though, and could use some rethinking.

I'd appreciate a look through from someone more familiar with all of this, to see if the approach even makes sense :)
