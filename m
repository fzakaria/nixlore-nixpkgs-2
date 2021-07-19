From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tomli: init at 1.0.4
Date: Mon, 19 Jul 2021 12:32:47 +0000
Message-ID: <130581.rc672255142@nixpkgs.nixlore.dev>
In-Reply-To: <130581.patch.0377ed903aed@nixpkgs.nixlore.dev>
References: <130581@nixpkgs.nixlore.dev> <130581.patch.0377ed903aed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130581#discussion_r672255142
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tomli/default.nix b/pkgs/development/python-modules/tomli/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-ld0PsYnxVH3RbLG/NpvLDj9UhAe+QgwCQVXgGgqh8kE=";
> +  };
> +
> +  nativeBuildInputs = [
> +    flit-core
> +    pytestCheckHook

The `pytestCheckHook` should be in `checkInputs`.
