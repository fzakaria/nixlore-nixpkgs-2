From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Mix release closure size
Date: Sun, 06 Jun 2021 02:33:30 +0000
Message-ID: <125885.rc646062495@nixpkgs.nixlore.dev>
In-Reply-To: <125885.rc646058022@nixpkgs.nixlore.dev>
References: <125885@nixpkgs.nixlore.dev> <125885.rc646058022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125885#discussion_r646062495
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
> @@ -23,15 +23,14 @@ let
>  in
>  assert mixNixDeps != { } -> mixFodDeps == null;
>  stdenv.mkDerivation (overridable // {
> -  nativeBuildInputs = nativeBuildInputs ++ [ erlang hex elixir makeWrapper git ];
> +  nativeBuildInputs = nativeBuildInputs ++ [ erlang hex elixir makeWrapper git gnused ];

good catch, I forgot to remove it
