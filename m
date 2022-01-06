From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana: testnet cli init at 1.9.2
Date: Thu, 06 Jan 2022 21:02:09 +0000
Message-ID: <152055.rc779862989@nixpkgs.nixlore.dev>
In-Reply-To: <152055.rc779484722@nixpkgs.nixlore.dev>
References: <152055@nixpkgs.nixlore.dev> <152055.rc779484722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152055#discussion_r779862989
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/solana/default.nix b/pkgs/applications/blockchains/solana/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +, lib
> +, rustPlatform
> +, IOKit
> +, Security
> +, AppKit
> +, openssl
> +, pkg-config
> +, rustfmt

I ran into some issues with the tests in https://github.com/NixOS/nixpkgs/pull/121009, but that was for the full test suite, not limited to `cli`. A few of those issues have been fixed in the meantime, but most haven’t. I can try and build this, maybe the tests for just `cli` are actually fine.
