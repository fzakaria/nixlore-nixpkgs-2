From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readexe: init at 0.1.3
Date: Mon, 07 Aug 2023 19:54:33 +0000
Message-ID: <247799.rc1286330182@nixpkgs.nixlore.dev>
In-Reply-To: <247799.rc1286292039@nixpkgs.nixlore.dev>
References: <247799@nixpkgs.nixlore.dev> <247799.rc1286292039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247799#discussion_r1286330182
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

If you think it's best :D
