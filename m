From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiledb: 2.3.3 -> 2.14.1
Date: Tue, 06 Jun 2023 19:37:35 +0000
Message-ID: <219922.rc1220217129@nixpkgs.nixlore.dev>
In-Reply-To: <219922.patch.baba68afed55@nixpkgs.nixlore.dev>
References: <219922@nixpkgs.nixlore.dev> <219922.patch.baba68afed55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219922#discussion_r1220217129
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tiledb/default.nix b/pkgs/development/libraries/tiledb/default.nix
> @@ -11,6 +11,7 @@
>  , openssl
>  , boost
>  , libpqxx
> +, git

Why is this now required?
