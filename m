From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 1.0.0 -> 3.1.0
Date: Sun, 06 Nov 2022 23:39:21 +0000
Message-ID: <186316.rc1014914440@nixpkgs.nixlore.dev>
In-Reply-To: <186316.rc998193755@nixpkgs.nixlore.dev>
References: <186316@nixpkgs.nixlore.dev> <186316.rc998193755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186316#discussion_r1014914440
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-appservice-discord/default.nix b/pkgs/servers/matrix-appservice-discord/default.nix
> @@ -1,35 +1,57 @@
> [...]
> +  };
> 
>    pkgConfig = {
> +    "@matrix-org/matrix-sdk-crypto-nodejs" = {
> +      # Building this native Rust dependency requires the `napi` tool from
> +      # `napi-rs`, which isn't available in nixpkgs at the time of writing.
> +      # Because appservice-discord does not really make use of this library
> +      # anyway, we can snip it off to neutralise loading errors.

My email reply landed outside of the thread it seems:
https://github.com/NixOS/nixpkgs/pull/186316#issuecomment-1282450133
