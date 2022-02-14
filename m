From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.treeo: 0.4.0 -> 0.0.9
Date: Mon, 14 Feb 2022 20:58:06 +0000
Message-ID: <159933.r882176584@nixpkgs.nixlore.dev>
In-Reply-To: <159933@nixpkgs.nixlore.dev>
References: <159933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159933#pullrequestreview-882176584
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Using `0.0.9` instead of `0.4.0` looks the right step, thanks for catching the issue!

The only issue is with propagating `jaxlib`, please revert that part and I'll approve the rest.
