From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New GCC packaging -- separating compilers from runtime libraries
Date: Tue, 21 Feb 2023 19:33:20 +0000
Message-ID: <132340.c1438991292@nixpkgs.nixlore.dev>
In-Reply-To: <132340@nixpkgs.nixlore.dev>
References: <132340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132340#issuecomment-1438991292
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs sure, I will once I get home.

Also, do note I believe this *is* incremental. The only reason I didn't merge it yet (with the broken libraries removed) is because I was replacing the old libgcc and libstdc++ packages. We could just leave in place instead and then this would be completely standalone, like building the new bridge next to the old bridge that is to be replaced and then demolished.

I suppose that probably is then best route for this, but we can return to it after your boostrap one :).
