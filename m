From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wine{Unstable,Staging}: 5.20 -> 5.21 / wineStable: 5.0.2 -> 5.0.3 / airwave: mark as broken
Date: Mon, 23 Nov 2020 10:49:59 +0000
Message-ID: <103233.c732081701@nixpkgs.nixlore.dev>
In-Reply-To: <103233@nixpkgs.nixlore.dev>
References: <103233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103233#issuecomment-732081701
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pstn I mean add one more commit with 5.22 on top of this, or merge it and do 5.22 separately due rootcert issue.
I like to see all versions in history.

@dasJ they split reading root certs between rootcert.c and `dlls/crypt32/unixlib.c`

PS btw, I thinking about side repo, with auto updating all wines by hashes on their site (and by pushing to wine-staging probably) -- what you think about it?
