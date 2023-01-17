From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] copier: init at 7.0.1
Date: Tue, 17 Jan 2023 12:27:56 +0000
Message-ID: <210389.rc1072147220@nixpkgs.nixlore.dev>
In-Reply-To: <210389.patch.a3ff34620d9c@nixpkgs.nixlore.dev>
References: <210389@nixpkgs.nixlore.dev> <210389.patch.a3ff34620d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210389#discussion_r1072147220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyyaml-include/default.nix b/pkgs/development/python-modules/pyyaml-include/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "sha256-9/vrjnG1C+Dm4HRy98edv7GhW63pyToHg2n/SeV+Z3E=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pyyaml
> +    setuptools-scm
> +    setuptools-scm-git-archive
> +    toml

I assume this is for setuptools-scm[toml] which is always included in setuptools-scm.
