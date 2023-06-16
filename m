From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libretranslate: init at 1.3.11
Date: Fri, 16 Jun 2023 11:36:28 +0000
Message-ID: <228563.rc1232132676@nixpkgs.nixlore.dev>
In-Reply-To: <228563.patch.44733abecd96@nixpkgs.nixlore.dev>
References: <228563@nixpkgs.nixlore.dev> <228563.patch.44733abecd96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228563#discussion_r1232132676
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argos-translate-files/default.nix b/pkgs/development/python-modules/argos-translate-files/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  # required for import check to work (argostranslate)
> +  env = {
> +    XDG_DATA_HOME = "/tmp";
> +    XDG_CACHE_HOME = "/tmp";
> +  };
> +
> +  pythonImportsCheck = [ "argostranslatefiles" ];

```suggestion
  pythonImportsCheck = [ "argostranslatefiles" ];
  
  doCheck = false; # no tests
```
