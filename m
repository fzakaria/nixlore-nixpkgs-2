From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.markdown: 3.3.6 -> 3.3.7
Date: Tue, 10 May 2022 23:30:12 +0000
Message-ID: <171719.rc869753181@nixpkgs.nixlore.dev>
In-Reply-To: <171719.rc867552748@nixpkgs.nixlore.dev>
References: <171719@nixpkgs.nixlore.dev> <171719.rc867552748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171719#discussion_r869753181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown/default.nix b/pkgs/development/python-modules/markdown/default.nix
> @@ -9,14 +9,16 @@
> [...]
>  buildPythonPackage rec {
>    pname = "markdown";
> -  version = "3.3.6";
> +  version = "3.3.7";
>  
>    disabled = pythonOlder "3.6";
>  
> +  format = "setuptools";

That is the ordering we normally use across many packages but it wasn't important enough to block the merge.
