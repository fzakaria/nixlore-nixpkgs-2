From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blockers for dropping the unsupported LibreSSL 3.4
Date: Sat, 25 Feb 2023 23:49:50 +0000
Message-ID: <216207.c1445228990@nixpkgs.nixlore.dev>
In-Reply-To: <216207@nixpkgs.nixlore.dev>
References: <216207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216207#issuecomment-1445228990
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm quite sure we can't. My history with that package is 49c51cdd516d51e3ebbb7930e5edb4174c25a0fa and f76d71f98f8b070f638a9ce8df3ec923deb7fd28. f76d71f98f8b070f638a9ce8df3ec923deb7fd28 happened, because someone did 36b5da498ce5634390eae97f43b09d942f6cb285.

iirc 36b5da498ce5634390eae97f43b09d942f6cb285 happened, because this package depends on ancient long unsupported openssl APIs that weren't part of `openssl_1_1` anymore.
