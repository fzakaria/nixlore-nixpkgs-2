From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.insteon-frontend-home-assistant: unpin setuptools dependency
Date: Sat, 19 Aug 2023 02:14:54 +0000
Message-ID: <248859.rc1299013002@nixpkgs.nixlore.dev>
In-Reply-To: <248859.patch.e48aeab62e74@nixpkgs.nixlore.dev>
References: <248859@nixpkgs.nixlore.dev> <248859.patch.e48aeab62e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248859#discussion_r1299013002
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix b/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix
> @@ -17,8 +19,18 @@ buildPythonPackage rec {
> [...]
> +      url = "https://github.com/pyinsteon/insteon-panel/commit/2297eb05668907edd03633f244e5876990e340c7.patch";
> +      hash = "sha256-kTu1+IwDrcdqelyK/vfhxw8MQBis5I1jag7YTytKQhs=";
> +    })
> +  ];
> +
>    nativeBuildInputs = [
>      setuptools
> +    wheel

Why add wheel given that the patch removes it?
