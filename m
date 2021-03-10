From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.keyring: 21.5.0 -> 23.0.0
Date: Wed, 10 Mar 2021 19:12:20 +0000
Message-ID: <115778.rc591797735@nixpkgs.nixlore.dev>
In-Reply-To: <115778.patch.537be645d5e4@nixpkgs.nixlore.dev>
References: <115778@nixpkgs.nixlore.dev> <115778.patch.537be645d5e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115778#discussion_r591797735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyring/default.nix b/pkgs/development/python-modules/keyring/default.nix
> @@ -1,43 +1,47 @@
> [...]
> +    pytestCheckHook
> +  ];
>  
> -  propagatedBuildInputs = [ dbus-python entrypoints ]
> -  ++ lib.optional stdenv.isLinux secretstorage
> -  ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
> +  propagatedBuildInputs = [
> +    importlib-metadata

The pythonOlder got lost.
