From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release 23.05] wasm-bindgen-cli: 0.2.84 -> 0.2.87
Date: Tue, 08 Aug 2023 23:21:22 +0000
Message-ID: <247270.c1670438797@nixpkgs.nixlore.dev>
In-Reply-To: <247270@nixpkgs.nixlore.dev>
References: <247270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247270#issuecomment-1670438797
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greetings !

- i am not sure this meets back porting criteria ( although I can be wrong )
- change `sha256` `cargoSha256` will result in merge conflicts for future backports
- it looks like the change is intented for external consumer ( outside of `<nixpkgs>`) in which case it's not necessary as you can do `overrideAttrs old: { src =   }`
