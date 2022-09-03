From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gatk : init at 4.2.6.1
Date: Sat, 03 Sep 2022 18:55:44 +0000
Message-ID: <185819.rc962191468@nixpkgs.nixlore.dev>
In-Reply-To: <185819.patch.95da30390282@nixpkgs.nixlore.dev>
References: <185819@nixpkgs.nixlore.dev> <185819.patch.95da30390282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185819#discussion_r962191468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/gatk/default.nix b/pkgs/applications/science/biology/gatk/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    url = "https://github.com/broadinstitute/gatk/releases/download/${version}/gatk-${version}.zip";
> +    sha256 = "0hjlsl7fxf3ankyjidqhwxc70gjh6z4lnjzw6b5fldzb0qvgfvy8";
> +  };
> +  installPhase =
> +    ''
> +    install -m755 -D $src/gatk $out/bin/
> +    install -m755 -D $src/gatk-package-${version}-local.jar $out/bin/
> +    '';

```suggestion

  installPhase = ''
    install -m755 -D $src/gatk $out/bin/
    install -m755 -D $src/gatk-package-${version}-local.jar $out/bin/
  '';

```
