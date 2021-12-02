From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bx-python: 0.8.11 -> 0.8.12
Date: Thu, 02 Dec 2021 22:18:28 +0000
Message-ID: <147980.rc761508103@nixpkgs.nixlore.dev>
In-Reply-To: <147980.rc758967887@nixpkgs.nixlore.dev>
References: <147980@nixpkgs.nixlore.dev> <147980.rc758967887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147980#discussion_r761508103
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bx-python/default.nix b/pkgs/development/python-modules/bx-python/default.nix
> @@ -3,14 +3,14 @@
>  
>  buildPythonPackage rec {
>    pname = "bx-python";
> -  version = "0.8.11";
> +  version = "0.8.12";
>    disabled = isPy27;

Great catch, thanks!
