From: "alejandrosame" <alejandrosame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kikit and kicad package set
Date: Wed, 04 Oct 2023 07:15:53 +0000
Message-ID: <249464.rc1345308130@nixpkgs.nixlore.dev>
In-Reply-To: <249464.rc1305967323@nixpkgs.nixlore.dev>
References: <249464@nixpkgs.nixlore.dev> <249464.rc1305967323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249464#discussion_r1345308130
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kikit/solidpython/default.nix b/pkgs/development/python-modules/kikit/solidpython/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    ply
> +    setuptools
> +    euclid3
> +
> +    prettytable
> +    oldPypng

We removed the module from the python package set and packaged the CLI application.
