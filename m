From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.mako: Add missing check dependency
Date: Wed, 03 Aug 2022 12:29:32 +0000
Message-ID: <182938.rc936603523@nixpkgs.nixlore.dev>
In-Reply-To: <182938.patch.7b7fe29819c7@nixpkgs.nixlore.dev>
References: <182938@nixpkgs.nixlore.dev> <182938.patch.7b7fe29819c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182938#discussion_r936603523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lingua/default.nix b/pkgs/development/python-modules/lingua/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    click
> +    polib
> +  ];
> +
> +  buildInputs = [

```suggestion
  nativeBuildInputs = [
```
also both build- and nativeBuildInputs goes before propagatedBuildInputs
