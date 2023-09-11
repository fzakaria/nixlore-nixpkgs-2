From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cachier: init at 2.2.1
Date: Mon, 11 Sep 2023 01:19:42 +0000
Message-ID: <254252.rc1320908777@nixpkgs.nixlore.dev>
In-Reply-To: <254252.rc1320612099@nixpkgs.nixlore.dev>
References: <254252@nixpkgs.nixlore.dev> <254252.rc1320612099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254252#discussion_r1320908777
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymongo-inmemory/default.nix b/pkgs/development/python-modules/pymongo-inmemory/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    pymongo
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    click

Then it should be in neither `nativeBuildInputs` nor `propagatedBuildInputs`.
