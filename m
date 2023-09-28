From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goat: init at unstable-2022-08-15
Date: Thu, 28 Sep 2023 22:24:23 +0000
Message-ID: <257103.rc1340717468@nixpkgs.nixlore.dev>
In-Reply-To: <257103.rc1338885044@nixpkgs.nixlore.dev>
References: <257103@nixpkgs.nixlore.dev> <257103.rc1338885044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257103#discussion_r1340717468
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goat/package.nix b/pkgs/by-name/go/goat/package.nix
> @@ -0,0 +1,26 @@
> +{ lib
> +, fetchFromGitHub
> +, buildGoModule

The order is described in the last line of https://nixos.org/manual/nixpkgs/stable/#sec-syntax. The change happens to be correct somehow.
