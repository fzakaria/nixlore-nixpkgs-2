From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bashate: init at 2.0.0
Date: Wed, 24 Mar 2021 20:30:19 +0000
Message-ID: <117469.rc600852048@nixpkgs.nixlore.dev>
In-Reply-To: <117469.rc600552311@nixpkgs.nixlore.dev>
References: <117469@nixpkgs.nixlore.dev> <117469.rc600552311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117469#discussion_r600852048
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/bashate/default.nix b/pkgs/development/tools/bashate/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    inherit pname version;
> +    sha256 = "05qsaaqfpvr6h4g19prbkpznwb9a4dwzyzivdzh9x80cgkq0r6gb";
> +  };
> +
> +  propagatedBuildInputs = [
> +    Babel
> +    pbr
> +    setuptools

It's a run-time requirement. `pbr` requires `pkg_resources` which is provided by `setuptools`.
