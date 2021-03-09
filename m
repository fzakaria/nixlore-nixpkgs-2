From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Tue, 09 Mar 2021 14:12:39 +0000
Message-ID: <112477.rc590402966@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r590402966
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/fetch-mix-deps.nix b/pkgs/development/beam-modules/fetch-mix-deps.nix
> @@ -1,8 +1,16 @@
>  { stdenvNoCC, lib, elixir, hex, rebar, rebar3, cacert, git }:
>  
> -{ name, version, sha256, src, mixEnv ? "prod", debug ? false, meta ? { } }:
> -
> -stdenvNoCC.mkDerivation ({
> +{ name

Same as in `buildMix`, I think we should rename `name` to `pname`.
