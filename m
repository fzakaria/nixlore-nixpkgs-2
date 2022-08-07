From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.heatshrink2: init at 0.11.0
Date: Sun, 07 Aug 2022 20:43:11 +0000
Message-ID: <182185.rc939720007@nixpkgs.nixlore.dev>
In-Reply-To: <182185.patch.bd3acb418116@nixpkgs.nixlore.dev>
References: <182185@nixpkgs.nixlore.dev> <182185.patch.bd3acb418116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182185#discussion_r939720007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/heatshrink2/default.nix b/pkgs/development/python-modules/heatshrink2/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +buildPythonPackage {
> +  inherit pname version;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-xihtHUuS+664Ow/YtfgxyTUNzRBG53blqqg9G+Q4Nfc=";
> +  };
> +

There are tests https://github.com/eerimoq/pyheatshrink/tree/master/tests . Are those being executed? Regardless of that we should add a pythonImportsCheck.
