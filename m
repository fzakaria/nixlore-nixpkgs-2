From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pystardict: init at 0.8
Date: Fri, 07 Jul 2023 00:09:17 +0000
Message-ID: <241711.rc1255049234@nixpkgs.nixlore.dev>
In-Reply-To: <241711.patch.4e68e8af0867@nixpkgs.nixlore.dev>
References: <241711@nixpkgs.nixlore.dev> <241711.patch.4e68e8af0867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241711#discussion_r1255049234
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pystardict/default.nix b/pkgs/development/python-modules/pystardict/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lig";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-YrZpIhyxfA3G7rP0SJ+EvzGwAXlne80AYilkj6cIDnA=";
> +  };
> +
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;

```suggestion
  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
```
