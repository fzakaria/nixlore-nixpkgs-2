From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] Add `haskell.lib.incremental` utility
Date: Tue, 29 Nov 2022 15:51:31 +0000
Message-ID: <203499.rc1034936322@nixpkgs.nixlore.dev>
In-Reply-To: <203499.rc1034150076@nixpkgs.nixlore.dev>
References: <203499@nixpkgs.nixlore.dev> <203499.rc1034150076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203499#discussion_r1034936322
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -79,6 +79,7 @@ in
>  , enableSeparateBinOutput ? false
>  , enableSeparateDataOutput ? false
>  , enableSeparateDocOutput ? doHaddock
> +, enableSeparateDistOutput ? false

If we were to go the `doInstallDist` route, then for consistency we would want to add both `doInstallDist` *and* `enableSeparateDistOutput`.  I can make that change, but I just wanted to check if that would be alright with you two
