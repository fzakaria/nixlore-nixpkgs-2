From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rebar3Relx: ignore deps in other profiles
Date: Tue, 08 Jun 2021 17:20:22 +0000
Message-ID: <125965.rc647643539@nixpkgs.nixlore.dev>
In-Reply-To: <125965.rc646215741@nixpkgs.nixlore.dev>
References: <125965@nixpkgs.nixlore.dev> <125965.rc646215741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125965#discussion_r647643539
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/rebar3/default.nix b/pkgs/development/tools/build-managers/rebar3/default.nix
> @@ -1,5 +1,5 @@
>  { lib, stdenv, fetchFromGitHub,
> -  fetchHex, erlang, makeWrapper,
> +  fetchHex, erlang, makeWrapper, runCommand,

thanks, missed this!
