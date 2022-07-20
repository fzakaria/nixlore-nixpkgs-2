From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss-mdns: 0.10.0 -> 0.15.1
Date: Wed, 20 Jul 2022 18:29:09 +0000
Message-ID: <182236.c1190616747@nixpkgs.nixlore.dev>
In-Reply-To: <182236@nixpkgs.nixlore.dev>
References: <182236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182236#issuecomment-1190616747
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's fine to drop the musl patch here. Openembedded dropped their patch anyway, stating:

> There's no point in building an NSS module for a C library that doesn't support NSS.

https://github.com/openembedded/openembedded-core/commit/e3197eeaf352cb5c578a675ce2a07881fad597e6
