From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maestral: enable darwin support
Date: Mon, 03 Jul 2023 07:44:08 +0000
Message-ID: <235871.rc1250413392@nixpkgs.nixlore.dev>
In-Reply-To: <235871.rc1249808522@nixpkgs.nixlore.dev>
References: <235871@nixpkgs.nixlore.dev> <235871.rc1249808522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235871#discussion_r1250413392
X-GitHub-Login: natsukium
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

Thanks for the suggestion.
I removed unnecessary `propagatedBuildInputs`.
