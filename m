From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bundlewrap: init at 4.15.0
Date: Wed, 26 Oct 2022 19:41:45 +0000
Message-ID: <197904.rc1006116748@nixpkgs.nixlore.dev>
In-Reply-To: <197904.patch.21a214fa9e8c@nixpkgs.nixlore.dev>
References: <197904@nixpkgs.nixlore.dev> <197904.patch.21a214fa9e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197904#discussion_r1006116748
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bundlewrap/default.nix b/pkgs/development/python-modules/bundlewrap/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    owner = "bundlewrap";
> +    repo = "bundlewrap";
> +    rev = "${version}";
> +    sha256 = "sha256-O31lh43VyaFnd/IUkx44wsgxkWubZKzjsKXzHwcGox0";
> +  };
> +
> +  propagatedBuildInputs = [
> +    cryptography jinja2 Mako passlib pyyaml requests setuptools tomlkit librouteros

setuptools goes to nativeBuildInputs.
