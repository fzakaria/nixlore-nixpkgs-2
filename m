From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ride: init at 4.5.4097
Date: Mon, 22 Jan 2024 18:00:49 +0000
Message-ID: <250627.rc1462221269@nixpkgs.nixlore.dev>
In-Reply-To: <250627.rc1462204676@nixpkgs.nixlore.dev>
References: <250627@nixpkgs.nixlore.dev> <250627.rc1462204676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250627#discussion_r1462221269
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ride/package.nix b/pkgs/by-name/ri/ride/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +, buildNpmPackage
> +, fetchFromGitHub
> +, substituteAll
> +
> +, jq
> +, moreutils
> +, zip
> +, makeWrapper

I guess it can be a good default. My only issue with the binary wrapper is that it can't really resolve shell variables (and IIRC it can't resolve ~ either)
