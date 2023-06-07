From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbovnc: 3.0.1 -> 3.0.3
Date: Wed, 07 Jun 2023 18:00:37 +0000
Message-ID: <235599.rc1221980736@nixpkgs.nixlore.dev>
In-Reply-To: <235599.patch.e470bc2b4832@nixpkgs.nixlore.dev>
References: <235599@nixpkgs.nixlore.dev> <235599.patch.e470bc2b4832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235599#discussion_r1221980736
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/turbovnc/default.nix b/pkgs/tools/admin/turbovnc/default.nix
> @@ -28,13 +29,13 @@
> [...]
> +  version = "3.0.3";
>  
>    src = fetchFromGitHub {
>      owner = "TurboVNC";
>      repo = "turbovnc";
>      rev = version;
> -    sha256 = "sha256-GRY6aW6Kvy5sDQRiOVz2cUgKEG0IMveh80S26/rGWdM=";
> +    sha256 = "sha256-akkkbDb5ZHTG5GEEeDm1ns60GedQ+DnFXgVMZumRQHc=";

```suggestion
    hash = "sha256-akkkbDb5ZHTG5GEEeDm1ns60GedQ+DnFXgVMZumRQHc=";
```
