From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.aiopvapi: 1.6.19 -> 2.0.1
Date: Fri, 09 Sep 2022 17:40:28 +0000
Message-ID: <190368.rc967326268@nixpkgs.nixlore.dev>
In-Reply-To: <190368.patch.89347721c7a1@nixpkgs.nixlore.dev>
References: <190368@nixpkgs.nixlore.dev> <190368.patch.89347721c7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190368#discussion_r967326268
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiopvapi/default.nix b/pkgs/development/python-modules/aiopvapi/default.nix
> @@ -18,8 +18,8 @@ buildPythonPackage rec {
>      owner = "sander76";
>      repo = "aio-powerview-api";
>      # no tags on git, no sdist on pypi: https://github.com/sander76/aio-powerview-api/issues/12

The comment should have been removed and this is a home-assistant leaf dependency the complete change was already in #190221
