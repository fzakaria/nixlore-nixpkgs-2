From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydicom: 2.1.1 -> 2.1.2
Date: Thu, 24 Dec 2020 23:30:18 +0000
Message-ID: <107550.rc548762919@nixpkgs.nixlore.dev>
In-Reply-To: <107550.rc548762073@nixpkgs.nixlore.dev>
References: <107550@nixpkgs.nixlore.dev> <107550.rc548762073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107550#discussion_r548762919
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydicom/default.nix b/pkgs/development/python-modules/pydicom/default.nix
> @@ -9,21 +9,49 @@
>  , pillow
>  }:
>  
> -buildPythonPackage rec {
> -  version = "2.1.1";
> +let
>    pname = "pydicom";

I did this way to reuse pname in `test_data` fetching.
