From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.virt-backup: init 0.5.4
Date: Wed, 11 May 2022 07:13:22 +0000
Message-ID: <172414.rc869947810@nixpkgs.nixlore.dev>
In-Reply-To: <172414.patch.2cfb998c1c1a@nixpkgs.nixlore.dev>
References: <172414@nixpkgs.nixlore.dev> <172414.patch.2cfb998c1c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172414#discussion_r869947810
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virt-backup/default.nix b/pkgs/development/python-modules/virt-backup/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    substituteInPlace setup.py \
> +      --replace '"appdirs", "argparse", "arrow", "libvirt-python", "lxml", "packaging", "PyYAML"' \
> +                '"appdirs", "arrow", "libvirt-python", "lxml", "packaging", "PyYAML"'
> +  '';
> +
> +  checkInputs = [
> +    deepdiff
> +    pytest-cov

We don't care about coverage. Please patch this out.
