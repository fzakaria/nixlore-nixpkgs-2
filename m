From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: 0.38.0 -> 1.0.0
Date: Sun, 30 Jul 2023 12:56:28 +0000
Message-ID: <246116.c1657137373@nixpkgs.nixlore.dev>
In-Reply-To: <246116@nixpkgs.nixlore.dev>
References: <246116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246116#issuecomment-1657137373
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would just change it back to not reusing pname in the source.

did that change, but didn't help with the ofborg-eval failure. I was explained that `yarnLock = src + "/yarn.lock";` creates an IFD (import from derivation) and that's a no-no.
