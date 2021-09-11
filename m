From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beautifulsoup4: 4.9.3 -> 4.10.0
Date: Sat, 11 Sep 2021 13:59:34 +0000
Message-ID: <137273.rc706616658@nixpkgs.nixlore.dev>
In-Reply-To: <137273.patch.231dd103c7a0@nixpkgs.nixlore.dev>
References: <137273@nixpkgs.nixlore.dev> <137273.patch.231dd103c7a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137273#discussion_r706616658
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beautifulsoup4/default.nix b/pkgs/development/python-modules/beautifulsoup4/default.nix
> @@ -1,20 +1,31 @@
> [...]
> +}:
>  
>  buildPythonPackage rec {
>    pname = "beautifulsoup4";
> -  version = "4.9.3";
> +  version = "4.10.0";
> +
> +  disabled = !isPy3k;

Please use pythonOlder.
