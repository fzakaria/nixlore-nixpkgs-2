From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readexe: init at 0.1.3
Date: Mon, 07 Aug 2023 19:34:49 +0000
Message-ID: <247799.rc1286316201@nixpkgs.nixlore.dev>
In-Reply-To: <247799.rc1286292039@nixpkgs.nixlore.dev>
References: <247799@nixpkgs.nixlore.dev> <247799.rc1286292039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247799#discussion_r1286316201
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/readexe/default.nix b/pkgs/development/tools/misc/readexe/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv
> +, fetchFromGitHub
> +, autoreconfHook
> +}:

weird, putting `stdenv` on the first line along with `lib` was a last minute change

but since when do we put the open brace on its own line?
