From: "gaelreyrol" <gaelreyrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biscuit-cli: 0.2.0 -> 0.4.0
Date: Fri, 30 Jun 2023 07:02:16 +0000
Message-ID: <240564.rc1247510124@nixpkgs.nixlore.dev>
In-Reply-To: <240564.rc1247212995@nixpkgs.nixlore.dev>
References: <240564@nixpkgs.nixlore.dev> <240564.rc1247212995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240564#discussion_r1247510124
X-GitHub-Login: gaelreyrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/biscuit-cli/default.nix b/pkgs/tools/security/biscuit-cli/default.nix
> @@ -1,25 +1,40 @@
> [...]
>    };
>  
> -  cargoLock = {
> -    outputHashes."biscuit-auth-3.0.0-alpha4" = "sha256-4SzOupoD33D0KHZyVLriGzUHy9XXnWK1pbgqOjJH4PI=";
> -    lockFile = ./Cargo.lock;
> +  cargoHash = "sha256-SHRqdKRAHkWK/pEVFYo3d+r761K4j9BkTg2angQOubk=";
> +
> +  patches = [ ./version-0.4.0.patch ];

Sure!
