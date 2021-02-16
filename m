From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] samba: fix cross-compilation
Date: Tue, 16 Feb 2021 07:24:39 +0000
Message-ID: <113263.rc576597674@nixpkgs.nixlore.dev>
In-Reply-To: <113263.patch.d798074f0388@nixpkgs.nixlore.dev>
References: <113263@nixpkgs.nixlore.dev> <113263.patch.d798074f0388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113263#discussion_r576597674
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tdb/default.nix b/pkgs/development/libraries/tdb/default.nix
> @@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [
> +    python3

maybe add `strictDeps = true` to avoid potential regressions.
