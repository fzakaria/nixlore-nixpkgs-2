From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immer: init at 0.8.0
Date: Wed, 16 Aug 2023 03:03:16 +0000
Message-ID: <248470.rc1295331561@nixpkgs.nixlore.dev>
In-Reply-To: <248470.rc1295248522@nixpkgs.nixlore.dev>
References: <248470@nixpkgs.nixlore.dev> <248470.rc1295248522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248470#discussion_r1295331561
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/immer/default.nix b/pkgs/development/libraries/immer/default.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, stdenv

Don't worry.
I asked because you set `dontBuild = true;` and it is typical in packages that do not need CC or CXX.
But since the code needs it somehow, just ignore what I said.
