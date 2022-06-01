From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: 2022.5.5 -> 2022.6.0
Date: Wed, 01 Jun 2022 17:59:59 +0000
Message-ID: <175759.rc887150678@nixpkgs.nixlore.dev>
In-Reply-To: <175759.rc887079194@nixpkgs.nixlore.dev>
References: <175759@nixpkgs.nixlore.dev> <175759.rc887079194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175759#discussion_r887150678
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybluez/default.nix b/pkgs/development/python-modules/pybluez/default.nix
> @@ -8,7 +8,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pybluez";
> -  version = "unstable-2022-01-28";
> +  version = "unstable-0.23";

Nix-update gone wrong, dropped the commit.
