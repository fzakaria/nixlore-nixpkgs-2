From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.openai: init at 0.11.4
Date: Thu, 16 Dec 2021 11:46:44 +0000
Message-ID: <147185.rc770466904@nixpkgs.nixlore.dev>
In-Reply-To: <147185.patch.33e53578f1eb@nixpkgs.nixlore.dev>
References: <147185@nixpkgs.nixlore.dev> <147185.patch.33e53578f1eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147185#discussion_r770466904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "O2O4+GkyMyAxJqMNgiyPKoSXeJk0HGAst02QV6c9mJs=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    openpyxl
> +    pandas
> +    pandas-stubs

You are sure this is required at runtime?
