From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maestral: enable darwin support
Date: Sun, 02 Jul 2023 21:47:17 +0000
Message-ID: <235871.rc1249808522@nixpkgs.nixlore.dev>
In-Reply-To: <235871.patch.600219a3db94@nixpkgs.nixlore.dev>
References: <235871@nixpkgs.nixlore.dev> <235871.patch.600219a3db94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235871#discussion_r1249808522
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rubicon-objc/default.nix b/pkgs/development/python-modules/rubicon-objc/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    setuptools-scm
> +  ];
> +
> +  propagatedBuildInputs = lib.optionals (pythonOlder "3.8") [
> +    importlib-metadata
> +  ];

We don't have anything older than 3.8 anymore.
