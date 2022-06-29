From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: remove pyopenssl as it is no longer recommended
Date: Wed, 29 Jun 2022 00:30:57 +0000
Message-ID: <179159.rc909100766@nixpkgs.nixlore.dev>
In-Reply-To: <179159.rc908146056@nixpkgs.nixlore.dev>
References: <179159@nixpkgs.nixlore.dev> <179159.rc908146056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179159#discussion_r909100766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/selenium/default.nix b/pkgs/development/python-modules/selenium/default.nix
> @@ -35,8 +35,7 @@ buildPythonPackage rec {
>      trio
>      trio-websocket
>      urllib3
> -  ] ++ urllib3.optional-dependencies.secure

It sill has a requirement in the requirements.txt and when you package things you don't double check everything https://github.com/SeleniumHQ/selenium/blob/trunk/py/requirements.txt#L20
