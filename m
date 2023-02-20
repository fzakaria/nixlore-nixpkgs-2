From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaycal: init at 3.9.10
Date: Mon, 20 Feb 2023 13:56:23 +0000
Message-ID: <187303.rc1111991008@nixpkgs.nixlore.dev>
In-Reply-To: <187303.patch.8e89e1cd8bca@nixpkgs.nixlore.dev>
References: <187303@nixpkgs.nixlore.dev> <187303.patch.8e89e1cd8bca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187303#discussion_r1111991008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/displaycal/default.nix b/pkgs/applications/graphics/displaycal/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +, argyllcms
> +, gsettings-desktop-schemas
> +, gtk3
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "displaycal";
> +  version = "3.9.10";

```suggestion
  version = "3.9.10";
  format = "setuptools";
```
at some point this will become mandatory :)
