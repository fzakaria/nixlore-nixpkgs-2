From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-embed: 0.8.0 -> 0.10.1
Date: Thu, 13 May 2021 14:03:34 +0000
Message-ID: <122513.rc631834420@nixpkgs.nixlore.dev>
In-Reply-To: <122513.rc631223842@nixpkgs.nixlore.dev>
References: <122513@nixpkgs.nixlore.dev> <122513.rc631223842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122513#discussion_r631834420
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-embed/default.nix b/pkgs/development/tools/rust/cargo-embed/default.nix
> @@ -1,22 +1,22 @@
> [...]
> -    owner = "probe-rs";
> -    repo = pname;
> -    rev = "v${version}";
> -    sha256 = "0klkgl7c42vhqxj6svw26lcr7rccq89bl17jn3p751x6281zvr35";
> +  src = fetchCrate {
> +    inherit pname version;
> +    sha256 = "1s6qwsqrr9y7hdpn23k2vcic19j4zbwisbxyp8bi7qc68329hf44";
>    };

> Anything can be uploaded to crates.io pretending to be the release.

Can you explain what you mean? Crates.io is the main way people install cargo extensions, and crates.io releases are immutable. So I'm not sure what the problem is. I'd like to understand the issue better.

Anyways, I made an issue upstream: https://github.com/probe-rs/cargo-embed/issues/219
