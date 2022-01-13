From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Thu, 13 Jan 2022 12:48:05 +0000
Message-ID: <154764.rc783926006@nixpkgs.nixlore.dev>
In-Reply-To: <154764.r851662817@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev> <154764.r851662817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#discussion_r783926006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-compress/default.nix b/pkgs/development/python-modules/flask-compress/default.nix
> @@ -8,18 +8,18 @@ buildPythonPackage rec {
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "28352387efbbe772cfb307570019f81957a13ff718d994a9125fa705efb73680";
> +    sha256 = "101nnzphb9sz2alr9n8qywzs2mqrz0ch0mq7ng7p5rxvxy3j6d98";
>    };
>  
> -  postPatch = ''
> +   postPatch = ''

Please revert these changes.
