From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgmatic: init at 1.5.12
Date: Thu, 18 Feb 2021 18:01:43 +0000
Message-ID: <113620.rc578634365@nixpkgs.nixlore.dev>
In-Reply-To: <113620.patch.c026da405631@nixpkgs.nixlore.dev>
References: <113620@nixpkgs.nixlore.dev> <113620.patch.c026da405631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113620#discussion_r578634365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/borgmatic/default.nix b/pkgs/tools/backup/borgmatic/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    ruamel_yaml
> +    requests
> +    setuptools
> +  ];
> +
> +  meta = with lib; {
> +    description =
> +      "Simple, configuration-driven backup software for servers and workstations";

```suggestion
    description = "Simple, configuration-driven backup software for servers and workstations";
```
