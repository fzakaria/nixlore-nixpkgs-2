From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hackagePackages: dontCheck cryptohash-sha512, dontCheck hnix-store-remote
Date: Mon, 04 Jan 2021 21:24:23 +0000
Message-ID: <108010.rc551577046@nixpkgs.nixlore.dev>
In-Reply-To: <108010.rc550877297@nixpkgs.nixlore.dev>
References: <108010@nixpkgs.nixlore.dev> <108010.rc550877297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108010#discussion_r551577046
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -222,6 +222,9 @@ self: super: {
>  
>    });
>  
> +  # The project by definition uses the network for tests.
> +  hnix-store-remote = dontCheck super.hnix-store-remote;

Great info. I thought the tests are effectful to the `/nix/store`.

Anyway, this PR would probably wait for a while.

Please feel free to notify me or open parallel PR, on yours decision.
