From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _7zz: 22.01 -> 23.01
Date: Thu, 17 Aug 2023 07:39:29 +0000
Message-ID: <249665.c1681792583@nixpkgs.nixlore.dev>
In-Reply-To: <249665@nixpkgs.nixlore.dev>
References: <249665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249665#issuecomment-1681792583
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`platforms.unix' includes darwin. Additionally, there is a `fix-build-on-darwin.patch' patch so at least at *some* point it worked. If 22.01 is fine on darwin, we need that fixed before this is merged.
