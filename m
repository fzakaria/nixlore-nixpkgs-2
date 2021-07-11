From: "jgarte" <jgarte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luakit: 2.2.1 -> 2.3
Date: Sun, 11 Jul 2021 18:07:38 +0000
Message-ID: <114717.c877840223@nixpkgs.nixlore.dev>
In-Reply-To: <114717@nixpkgs.nixlore.dev>
References: <114717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114717#issuecomment-877840223
X-GitHub-Login: jgarte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres Should [luasocket](https://search.nixos.org/packages?channel=unstable&show=lua53Packages.luasocket&from=0&size=50&sort=relevance&query=luasocket) be included in the build inputs since it is required by the new gopher module in 2.3 or should it be something that the user should install separately?

See here under _Update Information_ in the luakit 2.3 changelog: https://github.com/luakit/luakit/releases/tag/2.3

`* The gopher module needs luasocket installed.`
