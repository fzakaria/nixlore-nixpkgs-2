From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pass-secret-service: init at unstable-2020-04-12
Date: Wed, 04 Nov 2020 21:35:33 +0000
Message-ID: <102764.rc517644801@nixpkgs.nixlore.dev>
In-Reply-To: <102764.patch.efa1a8b5c43a@nixpkgs.nixlore.dev>
References: <102764@nixpkgs.nixlore.dev> <102764.patch.efa1a8b5c43a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102764#discussion_r517644801
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pass-secret-service/default.nix b/pkgs/applications/misc/pass-secret-service/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitHub, python3 }:
> +
> +with stdenv.lib;

Don't do that either: https://nix.dev/anti-patterns/language.html#with-attrset-expression
