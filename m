From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-jsonschema: init at 0.16.2
Date: Fri, 01 Jul 2022 16:48:48 +0000
Message-ID: <179809.rc912113436@nixpkgs.nixlore.dev>
In-Reply-To: <179809.patch.efcfeb4cd9ff@nixpkgs.nixlore.dev>
References: <179809@nixpkgs.nixlore.dev> <179809.patch.efcfeb4cd9ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179809#discussion_r912113436
X-GitHub-Login: SuperSandro2000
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

Whats about tests https://github.com/python-jsonschema/check-jsonschema/tree/main/tests ?
