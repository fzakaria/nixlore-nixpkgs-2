From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release 23.05] wasm-bindgen-cli: 0.2.84 -> 0.2.87
Date: Sun, 06 Aug 2023 21:44:24 +0000
Message-ID: <247270.c1666974540@nixpkgs.nixlore.dev>
In-Reply-To: <247270@nixpkgs.nixlore.dev>
References: <247270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247270#issuecomment-1666974540
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reasoning for `sha256 = hash` and `cargoSha256 = cargoHash` is so that there's no difference in the resulting derivations, and so, no rebuilds. If this is undesirable, let me know!
