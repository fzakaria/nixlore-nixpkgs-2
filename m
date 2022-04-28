From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.advocate: init at 1.0.0
Date: Thu, 28 Apr 2022 21:06:05 +0000
Message-ID: <170802.rc861310310@nixpkgs.nixlore.dev>
In-Reply-To: <170802.rc861294943@nixpkgs.nixlore.dev>
References: <170802@nixpkgs.nixlore.dev> <170802.rc861294943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170802#discussion_r861310310
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/advocate/default.nix b/pkgs/development/python-modules/advocate/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +buildPythonPackage rec {
> +  version = "1.0.0";
> +  pname = "advocate";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-G/EXDkEzQnmZZYAynFlOAXVAqw6vehUjI+dD8KhaNT0=";
> +  };

Done
