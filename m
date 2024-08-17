From: "IslandUsurper" <IslandUsurper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: cross compile support
Date: Sat, 17 Aug 2024 14:53:50 +0000
Message-ID: <222407.rc1720788065@nixpkgs.nixlore.dev>
In-Reply-To: <222407.rc1719965533@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev> <222407.rc1719965533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407#discussion_r1720788065
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -13,6 +15,7 @@
>  , perl
>  , runtimeShell
>  , autoconf
> +, zlib

We don't actually need zlib, so it's removed.
