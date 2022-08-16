From: "larsr" <larsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torpy: init at 1.1.6
Date: Tue, 16 Aug 2022 10:45:03 +0000
Message-ID: <180229.rc946616938@nixpkgs.nixlore.dev>
In-Reply-To: <180229.rc946565279@nixpkgs.nixlore.dev>
References: <180229@nixpkgs.nixlore.dev> <180229.rc946565279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180229#discussion_r946616938
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torpy/default.nix b/pkgs/development/python-modules/torpy/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  checkPhase = ''
> +    pytest tests --ignore tests/integration
> +  '';

I used the example in https://ryantm.github.io/nixpkgs/languages-frameworks/python/ (search for "pytestCheckHook") as a template.
