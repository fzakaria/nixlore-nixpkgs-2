From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-bindgen-cli: 0.2.84 -> 0.2.87
Date: Wed, 19 Jul 2023 10:09:57 +0000
Message-ID: <232070.c1641808016@nixpkgs.nixlore.dev>
In-Reply-To: <232070@nixpkgs.nixlore.dev>
References: <232070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232070#issuecomment-1641808016
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, there's a problem here that I don't know how to best resolve: since the last wasm-bindgen bump, lldap was added with a dependency on wasm-bindgen 0.2.84 in its Cargo.lock. Since the wasm-bindgen cli version needs to exactly match the crate version, this PR breaks the lldap build.
> 
> How can this be fixed? The only thing I can think of is to just package multiple versions of wasm-bindgen-cli.

if you look at lldaps lockfile you can see that nothing is actually requiring specific version of wasm-bindgen-cli, it will be much easier to just bump version of lldap lockfile instead of introducing multiple versions
