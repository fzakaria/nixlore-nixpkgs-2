From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ifcfg: init at 0.23
Date: Fri, 21 Apr 2023 16:50:19 +0000
Message-ID: <225976.rc1173982077@nixpkgs.nixlore.dev>
In-Reply-To: <225976.patch.791355e38063@nixpkgs.nixlore.dev>
References: <225976@nixpkgs.nixlore.dev> <225976.patch.791355e38063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225976#discussion_r1173982077
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ifcfg/default.nix b/pkgs/development/python-modules/ifcfg/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "ftao";
> +    repo = "python-ifcfg";
> +    rev = "releases/${version}";
> +    hash = "sha256-j621Yx/LjLaHPZ1N95cUSGxl0qESISS+HeQJRETLeoo=";
> +  };
> +
> +  propagatedBuildInputs = [ iproute2 ];
> +

I think this can be removed.
```suggestion
```
