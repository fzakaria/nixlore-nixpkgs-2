From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] siril: init at 0.99.6
Date: Fri, 11 Dec 2020 06:34:39 +0000
Message-ID: <103338.rc540722467@nixpkgs.nixlore.dev>
In-Reply-To: <103338.patch.69741a7a483e@nixpkgs.nixlore.dev>
References: <103338@nixpkgs.nixlore.dev> <103338.patch.69741a7a483e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103338#discussion_r540722467
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/siril/default.nix b/pkgs/applications/science/astronomy/siril/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  configureScript = ''
> +    ${meson}/bin/meson --buildtype release nixbld .
> +  '';
> +
> +  postConfigure = ''
> +    cd nixbld
> +  '';

```suggestion
  postConfigure = ''
    cd nixbld
  '';

  configureScript = ''
    ${meson}/bin/meson --buildtype release nixbld .
  '';
```
