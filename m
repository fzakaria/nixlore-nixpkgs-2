From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: Fix extension path. Fixes NoScript.
Date: Fri, 13 Nov 2020 12:17:10 +0000
Message-ID: <103570.c726733360@nixpkgs.nixlore.dev>
In-Reply-To: <103570@nixpkgs.nixlore.dev>
References: <103570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103570#issuecomment-726733360
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backported:
`20.09`: 306596c9cf068cb257bc6057d0086ec297f33429
`20.03`: 9315a5fcd82c696ba51ee84d72bba1b400f48699

What I did to test: I set the security level to safest and verified that JS is disabled. For both channels on `x86_64-linux`.
