From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] map-machine: init at unstable-2022-10-26
Date: Thu, 05 Jan 2023 13:36:05 +0000
Message-ID: <198459.rc1062480471@nixpkgs.nixlore.dev>
In-Reply-To: <198459.patch.61465bcfaf73@nixpkgs.nixlore.dev>
References: <198459@nixpkgs.nixlore.dev> <198459.patch.61465bcfaf73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198459#discussion_r1062480471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/map-machine/default.nix b/pkgs/tools/graphics/map-machine/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  postFixup = ''
> +    patchPythonScript "$out/bin/.map-machine-wrapped"
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "Python renderer for OpenStreetMap with custom icons intended to display as many map features as possible";

```suggestion
    description = "Python renderer for OpenStreetMap with custom icons intended to display as many map features as possible";
```
