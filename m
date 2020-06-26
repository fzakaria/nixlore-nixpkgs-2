From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.gdown: init at 3.11.1
Date: Fri, 26 Jun 2020 01:55:10 +0000
Message-ID: <91462.rc445928231@nixpkgs.nixlore.dev>
In-Reply-To: <91462.rc445731886@nixpkgs.nixlore.dev>
References: <91462@nixpkgs.nixlore.dev> <91462.rc445731886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91462#discussion_r445928231
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gdown/default.nix b/pkgs/development/python-modules/gdown/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  propagatedBuildInputs = [ filelock requests tqdm setuptools ];
> +
> +  doCheck = false;
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/gdown --help > /dev/null
> +  '';

Sure, I made the changes and updated. I kept the `doCheck = false;` there to skip running this module's test.
