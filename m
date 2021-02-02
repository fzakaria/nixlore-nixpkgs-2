From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry2nix: 1.14.0 -> 1.15.2
Date: Tue, 02 Feb 2021 13:40:38 +0000
Message-ID: <111649.rc568608187@nixpkgs.nixlore.dev>
In-Reply-To: <111649.rc568603543@nixpkgs.nixlore.dev>
References: <111649@nixpkgs.nixlore.dev> <111649.rc568603543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111649#discussion_r568608187
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides.nix b/pkgs/development/tools/poetry2nix/poetry2nix/overrides.nix
> @@ -1317,4 +1401,47 @@ self: super:
> [...]
> +      postPatch = old.postPatch or "" + ''
> +        substituteInPlace setup.py --replace '"setuptools_scm>=3.2,<4"' '"setuptools_scm"'
> +      '';
> +    }
> +  );
> +
> +
>  }

This is auto-formatted using nixpkgs-fmt
