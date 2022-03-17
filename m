From: "m1-s" <m1-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.persistent-migration: dontCheck
Date: Thu, 17 Mar 2022 08:37:43 +0000
Message-ID: <164454.rc828871376@nixpkgs.nixlore.dev>
In-Reply-To: <164454.rc828307792@nixpkgs.nixlore.dev>
References: <164454@nixpkgs.nixlore.dev> <164454.rc828307792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164454#discussion_r828871376
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -174,6 +174,7 @@ self: super: {
>    marquise = dontCheck super.marquise;                  # https://github.com/anchor/marquise/issues/69
>    memcached-binary = dontCheck super.memcached-binary;
>    msgpack-rpc = dontCheck super.msgpack-rpc;
> +  persistent-migration = dontCheck super.persistent-migration;

done. thanks for the explanation.
