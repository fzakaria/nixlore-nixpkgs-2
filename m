From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxfetch: init at unstable-2023-07-31
Date: Mon, 18 Mar 2024 00:38:49 +0000
Message-ID: <244297.rc1527658467@nixpkgs.nixlore.dev>
In-Reply-To: <244297.rc1527636021@nixpkgs.nixlore.dev>
References: <244297@nixpkgs.nixlore.dev> <244297.rc1527636021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244297#discussion_r1527658467
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maxfetch/package.nix b/pkgs/by-name/ma/maxfetch/package.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, stdenvNoCC
> +, fetchFromGitHub
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {

Removed
