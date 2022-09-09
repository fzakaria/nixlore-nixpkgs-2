From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pdfstudio/pdfstudioviewer: improve package naming schemes and add/uprade to 2022.0.2
Date: Fri, 09 Sep 2022 09:28:54 +0000
Message-ID: <189813.rc966833653@nixpkgs.nixlore.dev>
In-Reply-To: <189813.patch.4bdd6b834d7a@nixpkgs.nixlore.dev>
References: <189813@nixpkgs.nixlore.dev> <189813.patch.4bdd6b834d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189813#discussion_r966833653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26222,14 +26222,19 @@ with pkgs;
> [...]
> +  pdfstudio2021 = import ../applications/misc/pdfstudio {
> +    inherit callPackage fetchurl libgccjit jdk11 jdk17;
> +    year = "2021";
> +  };
> +
> +  pdfstudio2022 = import ../applications/misc/pdfstudio {
> +    inherit callPackage fetchurl libgccjit jdk11 jdk17;
> +    year = "2022";

```suggestion
  pdfstudio2021 = callPackage ../applications/misc/pdfstudio {
    year = "2021";
  };

  pdfstudio2022 = callPackage  ../applications/misc/pdfstudio {
    year = "2022";
```
