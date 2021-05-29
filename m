From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.garages-amsterdam: init at 2.1.0
Date: Sat, 29 May 2021 12:32:19 +0000
Message-ID: <123177.rc641933032@nixpkgs.nixlore.dev>
In-Reply-To: <123177.rc637554999@nixpkgs.nixlore.dev>
References: <123177@nixpkgs.nixlore.dev> <123177.rc637554999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123177#discussion_r641933032
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/garages-amsterdam/default.nix b/pkgs/development/python-modules/garages-amsterdam/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, fetchFromGitHub
> +, pythonOlder
> +, aiohttp
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "garages-amsterdam";
> +  version = "2.0.4";

Thanks, updated.
