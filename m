From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quickemu: 3.15 -> 3.16
Date: Fri, 29 Jul 2022 14:31:49 +0000
Message-ID: <183631.rc933334303@nixpkgs.nixlore.dev>
In-Reply-To: <183631.patch.34d32cf3227b@nixpkgs.nixlore.dev>
References: <183631@nixpkgs.nixlore.dev> <183631.patch.34d32cf3227b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183631#discussion_r933334303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
> @@ -43,13 +43,13 @@ in
> [...]
> +  version = "3.16";
>  
>    src = fetchFromGitHub {
>      owner = "quickemu-project";
>      repo = "quickemu";
>      rev = version;
> -    sha256="sha256-ako/eh8cMWKvdrgm9VTgSH67nA2igKUlJZtBeH1bu4Y=";
> +    sha256="sha256-vzgCPpr0ThDXOkvaOcbyvNkJvvoFpDnx68f1Y8sWUcc=";

```suggestion
    sha256 = "sha256-vzgCPpr0ThDXOkvaOcbyvNkJvvoFpDnx68f1Y8sWUcc=";
```
