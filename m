From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: 0.8.25 -> 0.8.26
Date: Wed, 04 Nov 2020 16:59:59 +0000
Message-ID: <102812.rc517493449@nixpkgs.nixlore.dev>
In-Reply-To: <102812.patch.932efc3528cb@nixpkgs.nixlore.dev>
References: <102812@nixpkgs.nixlore.dev> <102812.patch.932efc3528cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102812#discussion_r517493449
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
> @@ -7,18 +7,16 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "1jdklmysr25rlwgx7pz0jw66j1w60h98kqghzjhr90zhynzh39lz";
> +    sha256 = "1bvma6k3gsjqh8w76k4kf52sjg8wxn1b7a409kmnmmvmd9j6z5ia";
>    };
>  
> -  cargoSha256 = "08yfafrspkd1g1mhlfwngbknkxjkyymbcga8n2rdsk7mz0hm0vgy";
> -
> -  cargoPatches = [ ./substrate-wasm-builder-runner.patch ];

This is no longer needed since we updated the version of `substrate-wasm-builder-runner` on the polkadot repo.
