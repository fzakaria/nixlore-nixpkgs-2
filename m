From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rdkit: init at 2020.09.3
Date: Mon, 21 Dec 2020 19:31:57 +0000
Message-ID: <107268.rc546890300@nixpkgs.nixlore.dev>
In-Reply-To: <107268.patch.8f1b6ae4519a@nixpkgs.nixlore.dev>
References: <107268@nixpkgs.nixlore.dev> <107268.patch.8f1b6ae4519a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107268#discussion_r546890300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    cp -r ${builtins.elemAt srcs 2}/* source/External/YAeHMOP/yaehmop
> +    cp -r ${builtins.elemAt srcs 3}/* source/External/FreeSASA/freesasa
> +
> +    find source -type d -exec chmod 755 {} +
> +    cp source/External/FreeSASA/freesasa2.c source/External/FreeSASA/freesasa/src
> +    ln -s ${rapidjson} source/External/rapidjson-1.1.0
> +  '';
> +  sourceRoot = "source";

```suggestion

  sourceRoot = "source";
```
