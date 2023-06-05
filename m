From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Mon, 05 Jun 2023 08:17:41 +0000
Message-ID: <224366.rc1217701553@nixpkgs.nixlore.dev>
In-Reply-To: <224366.rc1217579862@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev> <224366.rc1217579862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#discussion_r1217701553
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ankisyncd/default.nix b/pkgs/servers/ankisyncd/default.nix
> @@ -1,68 +1,58 @@
> [...]
> -, fetchFromGitHub
> -, python3
> -}:
> +{ lib, stdenvNoCC, fetchFromGitHub, rustPlatform, protobuf }:
>  
> -python3.pkgs.buildPythonApplication rec {
> +let
>    pname = "ankisyncd";

It should be called are anki-sync-server and are anki-sync-server-rs respectively then.

pname is purely for informational purposes; for us humans to interpret. Using unrelated names is just confusing.
