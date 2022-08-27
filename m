From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.django-compressor: Enable more tests
Date: Sat, 27 Aug 2022 19:03:04 +0000
Message-ID: <186298.rc956613345@nixpkgs.nixlore.dev>
In-Reply-To: <186298.rc946802353@nixpkgs.nixlore.dev>
References: <186298@nixpkgs.nixlore.dev> <186298.rc946802353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186298#discussion_r956613345
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/calmjs/default.nix b/pkgs/development/python-modules/calmjs/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    calmjs-parse
> +    calmjs-types
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +

After that pytestCheckHook ran 0 tests :(
