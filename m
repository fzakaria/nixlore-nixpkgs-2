From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python39Packages.fontmake: init at 3.3.0
Date: Wed, 27 Apr 2022 15:03:38 +0000
Message-ID: <170618.rc859914010@nixpkgs.nixlore.dev>
In-Reply-To: <170618.rc859839423@nixpkgs.nixlore.dev>
References: <170618@nixpkgs.nixlore.dev> <170618.rc859839423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170618#discussion_r859914010
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fs/default.nix b/pkgs/development/python-modules/fs/default.nix
> @@ -32,7 +33,7 @@ buildPythonPackage rec {
>    # strong cycle with paramaterized
>    doCheck = false;
>    checkInputs = [ pyftpdlib mock psutil pytestCheckHook ];
> -  propagatedBuildInputs = [ six appdirs pytz ]
> +  propagatedBuildInputs = [ six appdirs pytz setuptools ]

But it is correct https://github.com/PyFilesystem/pyfilesystem2/blob/master/fs/__init__.py#L4
