From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.virt-backup: init 0.5.4
Date: Thu, 12 May 2022 09:10:44 +0000
Message-ID: <172414.rc871139039@nixpkgs.nixlore.dev>
In-Reply-To: <172414.rc869944988@nixpkgs.nixlore.dev>
References: <172414@nixpkgs.nixlore.dev> <172414.rc869944988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172414#discussion_r871139039
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/virt-backup/default.nix b/pkgs/development/python-modules/virt-backup/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  };
> +
> +  disabled = pythonOlder "3.5";
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace '"appdirs", "argparse", "arrow", "libvirt-python", "lxml", "packaging", "PyYAML"' \
> +                '"appdirs", "arrow", "libvirt-python", "lxml", "packaging", "PyYAML"'

Thank you for opening the PR
