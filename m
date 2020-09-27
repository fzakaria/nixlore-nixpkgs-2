From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkadot: 0.2.17 -> 0.8.24
Date: Sun, 27 Sep 2020 19:19:26 +0000
Message-ID: <98785.rc495605675@nixpkgs.nixlore.dev>
In-Reply-To: <98785.rc495603310@nixpkgs.nixlore.dev>
References: <98785@nixpkgs.nixlore.dev> <98785.rc495603310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98785#discussion_r495605675
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polkadot/substrate-wasm-builder-runner.patch b/pkgs/applications/blockchains/polkadot/substrate-wasm-builder-runner.patch
> @@ -0,0 +1,25 @@
> [...]
> ++++ b/Cargo.toml
> +@@ -112,3 +112,6 @@ polkadot = { path = "/usr/bin/polkadot" }
> + 
> + [package.metadata.rpm.files]
> + "../scripts/packaging/polkadot.service" = { path = "/usr/lib/systemd/system/polkadot.service", mode = "644" }
> ++
> ++[patch.crates-io]
> ++substrate-wasm-builder-runner = { git = "https://github.com/paritytech/substrate", branch = "master" }

https://github.com/NixOS/nixpkgs/pull/98785/files#diff-71369739716eac7dd99e9da07e1f4944R11

That's done here in the `Cargo.lock`.
