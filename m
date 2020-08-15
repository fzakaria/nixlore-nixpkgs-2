From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule/vend: use upstream instead of fork
Date: Sat, 15 Aug 2020 18:19:50 +0000
Message-ID: <95487.rc471020799@nixpkgs.nixlore.dev>
In-Reply-To: <95487.patch.7624e09d2646@nixpkgs.nixlore.dev>
References: <95487@nixpkgs.nixlore.dev> <95487.patch.7624e09d2646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95487#discussion_r471020799
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vend/default.nix b/pkgs/development/tools/vend/default.nix
> @@ -1,28 +1,36 @@
> [...]
> +  hashes of packages using the `runVend` option are unchanged
> +  or updating their vendorSha256 hashes if necessary.
> +  */
> +  version = "1.0.2";
> +  # Disable the bot
> +  # nixpkgs-update: no auto update
> +
> +  # Disable `mod tidy`, patch was refused upstream

can you add a link to the PR/issue here?
