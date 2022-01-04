From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable MEMPROF on aarch64+musl
Date: Tue, 04 Jan 2022 18:39:16 +0000
Message-ID: <152323.c1005074183@nixpkgs.nixlore.dev>
In-Reply-To: <152323@nixpkgs.nixlore.dev>
References: <152323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152323#issuecomment-1005074183
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By chance ran into this today as well, <https://github.com/NixOS/nixpkgs/pull/153463>, just ended up disabling it for musl in general, can you test if that PR fixes the problem for you? I'd prefer not to introduce another conditional.

I also ended up disabling the ORC runtime, but seems like this builds with musl?
