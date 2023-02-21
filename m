From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python310Packages.syrupy: 3.0.6 -> 4.0.1
Date: Tue, 21 Feb 2023 10:52:54 +0000
Message-ID: <217405.rc1112892697@nixpkgs.nixlore.dev>
In-Reply-To: <217405.rc1112663205@nixpkgs.nixlore.dev>
References: <217405@nixpkgs.nixlore.dev> <217405.rc1112663205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217405#discussion_r1112892697
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/syrupy/default.nix b/pkgs/development/python-modules/syrupy/default.nix
> @@ -1,22 +1,25 @@
> [...]
> +  disabled = pythonOlder "3.8.1";
> +
>    src = fetchFromGitHub {
>      owner = "tophat";
>      repo = "syrupy";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-8DdPgah1cWVY9YZT78otlAv7X00iwxfi+Fkn3OmLgeM=";
> +    hash = "sha256-78gVNu+VrhtApDEpMlYeZIrUVbrEniHUXSYL+8UxgJY=";

Thanks, fixed.
