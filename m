From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pip-audit: 2.4.1 -> 2.4.2
Date: Sat, 23 Jul 2022 18:33:48 +0000
Message-ID: <182601.rc928152457@nixpkgs.nixlore.dev>
In-Reply-To: <182601@nixpkgs.nixlore.dev>
References: <182601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182601#discussion_r928152457
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydeps/default.nix b/pkgs/development/python-modules/pydeps/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pydeps";
> -  version = "1.10.18";
> +  version = "1.10.22";

It doesn't look like this package is depended on by anything in Nixpkgs (including pip-audit), why bump it here?
