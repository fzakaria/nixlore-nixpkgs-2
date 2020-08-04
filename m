From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.brother: init at 0.1.14
Date: Tue, 04 Aug 2020 20:00:40 +0000
Message-ID: <94568.rc465297159@nixpkgs.nixlore.dev>
In-Reply-To: <94568.rc465290462@nixpkgs.nixlore.dev>
References: <94568@nixpkgs.nixlore.dev> <94568.rc465290462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94568#discussion_r465297159
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-tornasync/default.nix b/pkgs/development/python-modules/pytest-tornasync/default.nix
> @@ -0,0 +1,37 @@
> +{ lib, buildPythonPackage, fetchFromGitHub
> +, pytest, tornado }:
> +
> +buildPythonPackage rec {
> +  pname = "pytest-tornasync";
> +  version = "0.6.0.post2";

Done, thanks!
