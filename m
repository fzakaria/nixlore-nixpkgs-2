From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imposm: init at 0.11.1-unstable-2022-08-23
Date: Sat, 04 May 2024 16:00:19 +0000
Message-ID: <254023.rc1590010398@nixpkgs.nixlore.dev>
In-Reply-To: <254023.patch.3e1836442c6e@nixpkgs.nixlore.dev>
References: <254023@nixpkgs.nixlore.dev> <254023.patch.3e1836442c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254023#discussion_r1590010398
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/imposm/default.nix b/pkgs/tools/misc/imposm/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, buildGoModule
> +, leveldb
> +, geos
> +}:
> +
> +buildGoModule rec {
> +  pname = "imposm";
> +  version = "0.11.1-unstable-2022-08-23";

0.12.0 is out
