From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.advantage_air: init at 0.2.1
Date: Tue, 29 Dec 2020 22:54:27 +0000
Message-ID: <107894.rc549879545@nixpkgs.nixlore.dev>
In-Reply-To: <107894@nixpkgs.nixlore.dev>
References: <107894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107894#discussion_r549879545
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/advantage_air/default.nix b/pkgs/development/python-modules/advantage_air/default.nix
> @@ -0,0 +1,26 @@
> +{ aiohttp, buildPythonPackage, fetchPypi, lib, pythonOlder }:
> +
> +buildPythonPackage rec {
> +  pname = "advantage_air";
> +  version = "0.2.1";

The latest release is [0.2.2](https://github.com/Bre77/advantage_air/commit/f7963d16ea782e84595b55663971d0f303586dec).
