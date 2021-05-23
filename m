From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.garages-amsterdam: init at 2.1.0
Date: Sun, 23 May 2021 14:27:59 +0000
Message-ID: <123177.rc637554999@nixpkgs.nixlore.dev>
In-Reply-To: <123177.patch.626280bf74ae@nixpkgs.nixlore.dev>
References: <123177@nixpkgs.nixlore.dev> <123177.patch.626280bf74ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123177#discussion_r637554999
X-GitHub-Login: lukegb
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

2.1.0 just got released
