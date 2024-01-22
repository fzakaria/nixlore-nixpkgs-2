From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ride: init at 4.5.4097
Date: Mon, 22 Jan 2024 17:53:47 +0000
Message-ID: <250627.rc1462213932@nixpkgs.nixlore.dev>
In-Reply-To: <250627.rc1462204676@nixpkgs.nixlore.dev>
References: <250627@nixpkgs.nixlore.dev> <250627.rc1462204676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250627#discussion_r1462213932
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

Does the normal shell-type `makeWrapper` just not work on Darwin? Or is there some more complicated reason behind it?
