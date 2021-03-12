From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jackett: 0.17.668 -> 0.17.677
Date: Fri, 12 Mar 2021 21:55:04 +0000
Message-ID: <115945.c797777995@nixpkgs.nixlore.dev>
In-Reply-To: <115945@nixpkgs.nixlore.dev>
References: <115945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115945#issuecomment-797777995
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I smoke-tested this change on Darwin and it's fine there fwiw.

I'd note that I was the one who switched this derivation _from_ platform-specific binaries to the mono version, largely because a few similar derivations do that too (sonarr, radarr, jellyfin IIRC), and it's somewhat less maintenance overall. The trade-off is that there's then a first-run notification in the app suggesting that a platform-specific binary be used instead. I don't know what approach is best going forward, just wanted to share this context.
