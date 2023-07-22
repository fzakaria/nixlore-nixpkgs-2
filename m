From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nhentai: 0.4.16 -> 0.5.3
Date: Sat, 22 Jul 2023 22:13:44 +0000
Message-ID: <244690.rc1271353912@nixpkgs.nixlore.dev>
In-Reply-To: <244690.rc1271254107@nixpkgs.nixlore.dev>
References: <244690@nixpkgs.nixlore.dev> <244690.rc1271254107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244690#discussion_r1271353912
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nhentai/default.nix b/pkgs/applications/misc/nhentai/default.nix
> @@ -1,13 +1,21 @@
> [...]
>  python3Packages.buildPythonApplication rec {
>    pname = "nhentai";
> -  version = "0.4.16";
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "sha256-2lzrQqUx3lPM+OAUO/SwT+fAuG7kWmUnTACNUiP7d1M=";
> +  version = "0.5.3";
> +  src = fetchFromGitHub {

I tried fetching from pypi, but the build fails. I think this is the reason why the package was not automatically updated by the bot (r-ryantm)
