From: "sudosubin" <sudosubin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-jsonschema: init at 0.16.2
Date: Sat, 02 Jul 2022 16:58:16 +0000
Message-ID: <179809.rc912381120@nixpkgs.nixlore.dev>
In-Reply-To: <179809.rc912113436@nixpkgs.nixlore.dev>
References: <179809@nixpkgs.nixlore.dev> <179809.rc912113436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179809#discussion_r912381120
X-GitHub-Login: sudosubin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/check-jsonschema/default.nix b/pkgs/development/tools/check-jsonschema/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  propagatedBuildInputs = [
> +    ruamel-yaml
> +    jsonschema
> +    identify
> +    requests
> +    click
> +  ];
> +

thanks, I added missing pytest check hook with extra dependencies: https://github.com/NixOS/nixpkgs/pull/179809/commits/5754c0856babb5587a2a00bc866c6bbdb8c088ae
