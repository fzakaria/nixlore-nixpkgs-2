From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rebar3Relx: ignore deps in other profiles
Date: Mon, 07 Jun 2021 01:03:00 +0000
Message-ID: <125965.rc646215741@nixpkgs.nixlore.dev>
In-Reply-To: <125965.patch.2dddca8451d8@nixpkgs.nixlore.dev>
References: <125965@nixpkgs.nixlore.dev> <125965.patch.2dddca8451d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125965#discussion_r646215741
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
> @@ -1,5 +1,5 @@
>  { lib, stdenv, fetchFromGitHub,
> -  fetchHex, erlang, makeWrapper,
> +  fetchHex, erlang, makeWrapper, runCommand,

are you still using this?
