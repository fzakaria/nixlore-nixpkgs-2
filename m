From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Sun, 07 Feb 2021 06:11:52 +0000
Message-ID: <112262.rc571553711@nixpkgs.nixlore.dev>
In-Reply-To: <112262.patch.cfc5413763ae@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.patch.cfc5413763ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r571553711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fiat/default.nix b/pkgs/development/python-modules/fiat/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    runHook postCheck
> +  '';
> +
> +  meta = {
> +    description = "Automatic generation of finite element basis functions";
> +    homepage = "https://fenicsproject.org/";
> +    platforms = lib.platforms.all;
> +    license = lib.licenses.lgpl3;

```suggestion
    license = licenses.lgpl3;
```

lgpl3Only or lgpl3Plus? Missing maintainers.
