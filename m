From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ansible-doctor: init at 1.2.1
Date: Sun, 27 Mar 2022 16:12:48 +0000
Message-ID: <165289.rc835929753@nixpkgs.nixlore.dev>
In-Reply-To: <165289.patch.0ef218c4a12d@nixpkgs.nixlore.dev>
References: <165289@nixpkgs.nixlore.dev> <165289.patch.0ef218c4a12d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165289#discussion_r835929753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-doctor/default.nix b/pkgs/development/python-modules/ansible-doctor/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +# pythonPackages
> +, anyconfig
> +, appdirs
> +, colorama
> +, environs
> +, jinja2
> +, jsonschema

```suggestion
, jsonschema
, nested-lookup
```
