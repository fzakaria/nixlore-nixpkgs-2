From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cffi: patch closures to work on M1 machines
Date: Sun, 21 Aug 2022 20:13:13 +0000
Message-ID: <187636.rc950894504@nixpkgs.nixlore.dev>
In-Reply-To: <187636.rc950888666@nixpkgs.nixlore.dev>
References: <187636@nixpkgs.nixlore.dev> <187636.rc950888666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187636#discussion_r950894504
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
> @@ -11,6 +11,44 @@ if isPyPy then null else buildPythonPackage rec {
>      sha256 = "sha256-1AC/uaN7E1ElPLQCZxzqfom97MKU6AFqcH9tHYrJNPk=";
>    };
>  
> +  patches = [
> +    #

All the info sounds like a good candidate for the commit message rather than a code comment.
