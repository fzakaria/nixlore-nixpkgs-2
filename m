From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Sat, 21 Aug 2021 05:02:44 +0000
Message-ID: <131618.rc693304974@nixpkgs.nixlore.dev>
In-Reply-To: <131618@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#discussion_r693304974
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-small.nix b/nixos/release-small.nix
> @@ -4,7 +4,7 @@
>  
>  { nixpkgs ? { outPath = (import ../lib).cleanSource ./..; revCount = 56789; shortRev = "gfedcba"; }
>  , stableBranch ? false
> -, supportedSystems ? [ "x86_64-linux" ] # no i686-linux
> +, supportedSystems ? [ "x86_64-linux" "aarch64-linux" ] # no i686-linux

Nit: When rewording this commit also name it `smoke test`
