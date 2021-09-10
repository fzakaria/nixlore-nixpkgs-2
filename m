From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.unidecode: 1.2.0 -> 1.3.1
Date: Fri, 10 Sep 2021 17:18:55 +0000
Message-ID: <137293.rc706347165@nixpkgs.nixlore.dev>
In-Reply-To: <137293.patch.c59947fdd16b@nixpkgs.nixlore.dev>
References: <137293@nixpkgs.nixlore.dev> <137293.patch.c59947fdd16b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137293#discussion_r706347165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unidecode/default.nix b/pkgs/development/python-modules/unidecode/default.nix
> @@ -1,22 +1,33 @@
> [...]
> +  version = "1.3.1";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "8d73a97d387a956922344f6b74243c2c6771594659778744b2dbdaad8f6b727d";
> +  disabled = pythonOlder "3.5";
> +
> +  src = fetchFromGitHub {

Please update the octoprint override.
