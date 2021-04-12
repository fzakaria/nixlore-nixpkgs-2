From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.systembridge: init at 1.1.1
Date: Mon, 12 Apr 2021 12:17:04 +0000
Message-ID: <118937.rc611576315@nixpkgs.nixlore.dev>
In-Reply-To: <118937.patch.a8aa77b5dbde@nixpkgs.nixlore.dev>
References: <118937@nixpkgs.nixlore.dev> <118937.patch.a8aa77b5dbde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118937#discussion_r611576315
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/systembridge/default.nix b/pkgs/development/python-modules/systembridge/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, aiohttp
> +, buildPythonPackage
> +, fetchFromGitHub
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "systembridge";
> +  version = "1.0.0";

https://github.com/timmo001/system-bridge-connector-py/releases/tag/v1.1.0
