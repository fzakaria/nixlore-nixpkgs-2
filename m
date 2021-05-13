From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3-nix: init at 0.1.0
Date: Thu, 13 May 2021 17:18:17 +0000
Message-ID: <122632.rc631971909@nixpkgs.nixlore.dev>
In-Reply-To: <122632.patch.1064e2f612f9@nixpkgs.nixlore.dev>
References: <122632@nixpkgs.nixlore.dev> <122632.patch.1064e2f612f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122632#discussion_r631971909
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/rebar3-nix/default.nix b/pkgs/development/beam-modules/rebar3-nix/default.nix
> @@ -0,0 +1,19 @@
> +{ lib, buildRebar3, fetchFromGitHub }:
> +let
> +  name = "rebar3_nix";
> +  version = "0.1.0";
> +in buildRebar3 {
> +  inherit name version;

feel like this is a little more readable, but don't feel strongly
```suggestion
buildRebar3 rec {
  name = "rebar3_nix";
  version = "0.1.0";
```
