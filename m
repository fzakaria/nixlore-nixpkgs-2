From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python310Packages.asgiref: 3.5.2 -> 3.6.0; python310Packages.django: 4.1.7 -> 4.7.0 and enable tests
Date: Fri, 19 Jan 2024 12:04:57 +0000
Message-ID: <224557.rc1458897936@nixpkgs.nixlore.dev>
In-Reply-To: <224557.rc1458380279@nixpkgs.nixlore.dev>
References: <224557@nixpkgs.nixlore.dev> <224557.rc1458380279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224557#discussion_r1458897936
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django/4.nix b/pkgs/development/python-modules/django/4.nix
> @@ -43,14 +43,14 @@
> [...]
>  buildPythonPackage rec {
>    pname = "Django";
> -  version = "4.1.7";
> +  version = "4.2";
>    format = "pyproject";
>  
> -  disabled = pythonOlder "3.8";
> +  disabled = pythonOlder "3.10";

Probably a mix-up with 5.0.
