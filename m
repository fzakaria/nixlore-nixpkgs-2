From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wasmtime: 0.37.0 -> 0.38.0
Date: Fri, 19 Aug 2022 15:40:51 +0000
Message-ID: <178457.c1220819249@nixpkgs.nixlore.dev>
In-Reply-To: <178457@nixpkgs.nixlore.dev>
References: <178457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178457#issuecomment-1220819249
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this eligible for backporting to 22.05?

According to "Acceptable backport criteria" in https://nixos.org/manual/nixpkgs/stable/#submitting-changes-stable-release-branches, I would say so.

I will take care of fixing the derivation in the `master` branch and will backport 7042b2fd9cff1c454d4f970fe52ac61981fac77a, d4ed4c52e182be106c273a2ee5f7196ca78dc523, 03119abf6b7de3bb5c36efdeaa18c0fc296dbc87 and the commit that I'll submit to skip tests on x86_64-darwin as well.

That way we also get 0.39.1 in release-22.05.
