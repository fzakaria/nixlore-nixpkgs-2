From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goat: init at unstable-2022-08-15
Date: Wed, 27 Sep 2023 16:28:25 +0000
Message-ID: <257103.rc1338885044@nixpkgs.nixlore.dev>
In-Reply-To: <257103.patch.77a84ae4dd02@nixpkgs.nixlore.dev>
References: <257103@nixpkgs.nixlore.dev> <257103.patch.77a84ae4dd02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257103#discussion_r1338885044
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goat/package.nix b/pkgs/by-name/go/goat/package.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, fetchFromGitHub
> +, buildGoModule

Switch the order of these
It goes lib, stdenv/your builder then fetchers, then everything else ASCII sorted
