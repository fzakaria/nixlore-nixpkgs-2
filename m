From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.py-sr25519-bindings: 0.2.0 -> unstable-2023-03-15
Date: Wed, 10 May 2023 17:09:45 +0000
Message-ID: <231103.rc1190193506@nixpkgs.nixlore.dev>
In-Reply-To: <231103.patch.000000012c7b@nixpkgs.nixlore.dev>
References: <231103@nixpkgs.nixlore.dev> <231103.patch.000000012c7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231103#discussion_r1190193506
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-sr25519-bindings/default.nix b/pkgs/development/python-modules/py-sr25519-bindings/default.nix
> @@ -11,26 +11,24 @@
> [...]
>    disabled = pythonOlder "3.6";
>  
>    src = fetchFromGitHub {
>      owner = "polkascan";
>      repo = "py-sr25519-bindings";
> -    rev = "refs/tags/v${version}";
> -    hash = "sha256-Lu3J0+YeQHHKItOZTT24DlQAUJuE9fd+py6Eb46/MSE=";
> +    rev = "9127501235bf291d7f14f00ec373d0a5000a32cb";

This is not a build fix, this is a bump to a unstable revision, for which reason?
