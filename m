From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convco: init at 0.3.2
Date: Fri, 22 Jan 2021 00:39:10 +0000
Message-ID: <110375.rc562293128@nixpkgs.nixlore.dev>
In-Reply-To: <110375.rc562262155@nixpkgs.nixlore.dev>
References: <110375@nixpkgs.nixlore.dev> <110375.rc562262155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110375#discussion_r562293128
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/convco/default.nix b/pkgs/development/tools/convco/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, lib, fetchFromGitHub, openssl, perl, pkg-config, rustPlatform

Maybe it's just me, but I don't see any `isDarwin` usage ;)
