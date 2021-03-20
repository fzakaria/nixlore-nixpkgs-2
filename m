From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.setuptools-rust: 0.11.6 -> 0.12.1
Date: Sat, 20 Mar 2021 07:42:00 +0000
Message-ID: <116954.rc598078163@nixpkgs.nixlore.dev>
In-Reply-To: <116954.rc598020287@nixpkgs.nixlore.dev>
References: <116954@nixpkgs.nixlore.dev> <116954.rc598020287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116954#discussion_r598078163
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/setuptools-rust/default.nix b/pkgs/development/python-modules/setuptools-rust/default.nix
> @@ -11,12 +11,12 @@
>  
>  buildPythonPackage rec {
>    pname = "setuptools-rust";
> -  version = "0.11.6";
> +  version = "0.12.1";
>    disabled = isPy27;

Fixed. Also fixed the passthru test.
