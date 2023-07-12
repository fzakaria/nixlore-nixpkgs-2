From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 0.69.2 -> 0.70.2
Date: Wed, 12 Jul 2023 05:14:55 +0000
Message-ID: <241667.r1525531230@nixpkgs.nixlore.dev>
In-Reply-To: <241667@nixpkgs.nixlore.dev>
References: <241667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241667#pullrequestreview-1525531230
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good; just deployed your branch on my local instance and everything seems to work 👍🏻 

And could you please change the path in this example here to `plugins/oidc/server/auth/oidc.ts`? It seems stuff has been moved around since https://github.com/outline/outline/commit/21a1257d0652cb3d043c99b13db5884f3206708d
https://github.com/NixOS/nixpkgs/blob/451adc94255484eb751cac1d713c5f4bf6fee324/nixos/modules/services/web-apps/outline.nix#L32
