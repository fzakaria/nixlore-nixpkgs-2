From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readexe: init at 0.1.3
Date: Mon, 07 Aug 2023 19:45:02 +0000
Message-ID: <247799.rc1286323197@nixpkgs.nixlore.dev>
In-Reply-To: <247799.rc1286292039@nixpkgs.nixlore.dev>
References: <247799@nixpkgs.nixlore.dev> <247799.rc1286292039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247799#discussion_r1286323197
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/readexe/default.nix b/pkgs/development/tools/misc/readexe/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv
> +, fetchFromGitHub
> +, autoreconfHook
> +}:

> weird, putting stdenv on the first line along with lib was a last minute change

Yea this was mostly what I wanted to make you aware of it it wasn't intentional.

> but since when do we put the open brace on its own line?

There is an argument that can be made that it improves diffs, but there is no clear right answer. It's up to you ultimately.
