From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ackee: init at 3.1.1
Date: Wed, 23 Jun 2021 00:35:21 +0000
Message-ID: <122822.rc656671888@nixpkgs.nixlore.dev>
In-Reply-To: <122822.patch.c86a9a31d34d@nixpkgs.nixlore.dev>
References: <122822@nixpkgs.nixlore.dev> <122822.patch.c86a9a31d34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122822#discussion_r656671888
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/ackee/default.nix b/pkgs/servers/web-apps/ackee/default.nix
> @@ -0,0 +1,75 @@
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, makeWrapper
> +, mkYarnPackage
> +, nodejs
> +, python2

Oh no! I just noticed this! 🚨 `python2` is dead and we shouldn't be adding any new usage of it to nixpkgs! What about `python3`?
