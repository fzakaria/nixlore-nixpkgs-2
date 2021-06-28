From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.portalocker: 1.7.0 -> 2.3.0
Date: Mon, 28 Jun 2021 22:04:16 +0000
Message-ID: <128562.rc660146125@nixpkgs.nixlore.dev>
In-Reply-To: <128562.patch.1ca30a94b464@nixpkgs.nixlore.dev>
References: <128562@nixpkgs.nixlore.dev> <128562.patch.1ca30a94b464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128562#discussion_r660146125
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/python-packages.nix b/pkgs/tools/admin/azure-cli/python-packages.nix
> @@ -6,7 +6,7 @@ let
>      prePatch = (attrs.prePatch or "") + ''
>        rm -f azure_bdist_wheel.py tox.ini
>        substituteInPlace setup.py \
> -        --replace "cryptography>=2.3.1,<3.0.0" "cryptography"
> +        --replace "cryptography>=3.2,<3.4" "cryptography"

updated this substituteInPlace https://hydra.nixos.org/build/146088369/nixlog/99
`substituteStream(): WARNING: pattern 'cryptography>=2.3.1,<3.0.0' doesn't match anything in file 'setup.py'`
