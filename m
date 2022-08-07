From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pdm: 1.14.0 -> 2.1.2
Date: Sun, 07 Aug 2022 12:06:00 +0000
Message-ID: <182981.rc939656862@nixpkgs.nixlore.dev>
In-Reply-To: <182981.rc936382889@nixpkgs.nixlore.dev>
References: <182981@nixpkgs.nixlore.dev> <182981.rc936382889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182981#discussion_r939656862
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unearth/default.nix b/pkgs/development/python-modules/unearth/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    packaging
> +    requests
> +  ] ++ lib.optionals (pythonOlder "3.8") [
> +    cached-property
> +  ];
> +

i added the package to `pythonPackages`
