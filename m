From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niv: fix m1 mac build cycle
Date: Sun, 19 Dec 2021 23:27:50 +0000
Message-ID: <151358.r835915839@nixpkgs.nixlore.dev>
In-Reply-To: <151358@nixpkgs.nixlore.dev>
References: <151358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151358#pullrequestreview-835915839
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Separate outputs are very important to prevent users of just statically linked binaries from downloading megabytes upon megabytes of library closures.

I would like a fix of the underlying issue instead of upstreaming a workaround to the detriment of platforms where it works as intended. See also <https://github.com/NixOS/nixpkgs/issues/140774>
