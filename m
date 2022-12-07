From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rustPlatform.buildRustPackage: build auditable binaries
Date: Wed, 07 Dec 2022 05:33:58 +0000
Message-ID: <204686.c1340396762@nixpkgs.nixlore.dev>
In-Reply-To: <204686@nixpkgs.nixlore.dev>
References: <204686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204686#issuecomment-1340396762
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `cargo-auditable-cargo-wrapper` and based `buildRustPackage` on it. Not sure about the name, also considered `cargo-auditable.passthru.cargoWrapper` but didn't do that for the simplicity of this initial implementation. open to suggestions

Made `libsrvg` auditable as per @Shnatsel's suggestion since now it's possible with the wrapper

It should be simple to add auditable support for `buildRustCrate` as well, but I am not familiar with it so I'll leave it to someone else
