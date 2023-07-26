From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netlify-cli: use buildNpmPackage
Date: Wed, 26 Jul 2023 09:49:15 +0000
Message-ID: <243664.rc1274690570@nixpkgs.nixlore.dev>
In-Reply-To: <243664.patch.9a3b56fd9add@nixpkgs.nixlore.dev>
References: <243664@nixpkgs.nixlore.dev> <243664.patch.9a3b56fd9add@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243664#discussion_r1274690570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/netlify-cli/default.nix b/pkgs/development/web/netlify-cli/default.nix
> @@ -1,17 +1,41 @@
> [...]
> -    '';
> -    src = fetchFromGitHub {
> -      inherit (sourceInfo) owner repo rev sha256;
> -    };
> -    bypassCache = true;
> -    reconstructLock = true;
> -    passthru.tests.test = callPackage ./test.nix { };
> -    meta.maintainers = with lib.maintainers; [ roberth ];

I think we can carry over this maintainer
