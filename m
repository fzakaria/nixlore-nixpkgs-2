From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] valeronoi: init at 0.1.9
Date: Wed, 19 Jul 2023 12:55:02 +0000
Message-ID: <244342.rc1268034514@nixpkgs.nixlore.dev>
In-Reply-To: <244342.patch.ee0f7c7ce626@nixpkgs.nixlore.dev>
References: <244342@nixpkgs.nixlore.dev> <244342.patch.ee0f7c7ce626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244342#discussion_r1268034514
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/valeronoi/default.nix b/pkgs/tools/misc/valeronoi/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ccoors/Valeronoi/";
> +    description = " A WiFi mapping companion app for Valetudo ";

```suggestion
    description = "A WiFi mapping companion app for Valetudo";
```
