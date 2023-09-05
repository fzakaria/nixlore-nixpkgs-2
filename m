From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spyder: 5.4.2 -> 5.4.5
Date: Tue, 05 Sep 2023 08:41:11 +0000
Message-ID: <253252.rc1315574395@nixpkgs.nixlore.dev>
In-Reply-To: <253252.rc1315075963@nixpkgs.nixlore.dev>
References: <253252@nixpkgs.nixlore.dev> <253252.rc1315075963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253252#discussion_r1315574395
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
> @@ -41,24 +37,21 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-L8zgT7M7N+P5/9FQgf6ab7afUQXC1afzwUjAp6yKxC8=";
> +    hash = "sha256-/9p/8avjy1c3Dwos9Byx03kfVrRofVQus+Ae5beFnmo=";
>    };
>  
> -  patches = [
> -    ./dont-clear-pythonpath.patch

Actually it is still relevant, my mistake.
I just added it back.
