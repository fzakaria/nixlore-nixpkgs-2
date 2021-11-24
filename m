From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Register moz-phab package and dependencies
Date: Wed, 24 Nov 2021 23:02:46 +0000
Message-ID: <146430.rc756470687@nixpkgs.nixlore.dev>
In-Reply-To: <146430.rc753317108@nixpkgs.nixlore.dev>
References: <146430@nixpkgs.nixlore.dev> <146430.rc753317108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146430#discussion_r756470687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glean-parser/default.nix b/pkgs/development/python-modules/glean-parser/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    pytest
> +    pytest-runner

Please patch it out from the requirements by doing substituteInPlace in postPatch
