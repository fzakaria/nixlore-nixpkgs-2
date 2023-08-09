From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release 23.05] wasm-bindgen-cli: 0.2.84 -> 0.2.87
Date: Wed, 09 Aug 2023 23:04:33 +0000
Message-ID: <247270.c1672293292@nixpkgs.nixlore.dev>
In-Reply-To: <247270@nixpkgs.nixlore.dev>
References: <247270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247270#issuecomment-1672293292
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lelgenio your last point is very compelling, and I do agree with it, now we just need to find out if wasm-bindgen-cli fits back-porting criteria 

on one hand if API hasn't/shouldn't have changed, then it should be ok to backport
but  looking at  https://github.com/rustwasm/wasm-bindgen/compare/0.2.84...0.2.87

there are lot of changes, and I am not sure if all of them are minor/bugfixes

sorry, I'll leave it for someone else to decide
