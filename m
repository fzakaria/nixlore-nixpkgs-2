From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mustache-tcl: init at 1.1.3.4
Date: Thu, 25 May 2023 19:45:36 +0000
Message-ID: <231351.rc1205940819@nixpkgs.nixlore.dev>
In-Reply-To: <231351.patch.c7f171bb1466@nixpkgs.nixlore.dev>
References: <231351@nixpkgs.nixlore.dev> <231351.patch.c7f171bb1466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231351#discussion_r1205940819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mustache-tcl/default.nix b/pkgs/development/libraries/mustache-tcl/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    cp $src/pkgIndex.tcl $out/lib/mustache-tcl/pkgIndex.tcl
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ianka/mustache.tcl";
> +    description = "Tcl implementation of the mustache templating language";
> +    license = licenses.bsd2;
> +    platforms = platforms.all;

```suggestion
    platforms = tcllib.meta.platforms;
```
