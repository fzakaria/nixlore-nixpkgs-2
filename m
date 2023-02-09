From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python310Packages.fvcore: init at 0.1.5
Date: Thu, 09 Feb 2023 13:59:29 +0000
Message-ID: <215116.rc1101499433@nixpkgs.nixlore.dev>
In-Reply-To: <215116@nixpkgs.nixlore.dev>
References: <215116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215116#discussion_r1101499433
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iopath/default.nix b/pkgs/development/python-modules/iopath/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [
> +    "iopath"
> +  ];
> +
> +  meta = with lib; {
> +    description = " A python library that provides common I/O interface across different storage backends. ";



Don’t include a period at the end. (See https://nixos.org/manual/nixpkgs/unstable/#var-meta-description)

You should also remove the leading and trailing white space in description.
