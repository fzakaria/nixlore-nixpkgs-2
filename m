From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.genson: init at 1.2.2
Date: Fri, 16 Jun 2023 14:47:49 +0000
Message-ID: <237775.rc1232353003@nixpkgs.nixlore.dev>
In-Reply-To: <237775.rc1229906620@nixpkgs.nixlore.dev>
References: <237775@nixpkgs.nixlore.dev> <237775.rc1229906620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237775#discussion_r1232353003
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/genson/default.nix b/pkgs/development/python-modules/genson/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  disabled = pythonOlder "3.7";
> +
> +  # The Pypi tarball doesn't contain some test data
> +  src = fetchFromGitHub {
> +    owner = "wolverdude";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-3RaGY/F//Zt3aOH5ZO+jvRc6vn0+yT14MTYg6yCzO3w=";

Done
