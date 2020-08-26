From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomad: 0.12.2 -> 0.12.3
Date: Wed, 26 Aug 2020 23:55:09 +0000
Message-ID: <96414.c681182440@nixpkgs.nixlore.dev>
In-Reply-To: <96414@nixpkgs.nixlore.dev>
References: <96414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96414#issuecomment-681182440
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > pinning packages to a specific version for like a compiler is something that is done soo very commonly in nixpkgs that I don't ever think about it
> 
> I think it is relatively uncommon in go packages compared to the rest of nixpkgs.

I recall prs before and after 20.03 branched off where we had to cleanup old go overrides, and I think lots of prs from @kalbasit to make programs that break with newer versions to use old ones (or vice versa). What is uncommon doesn't mean it won't or could  be necessary.
