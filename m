From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djvu2pdf: fix broken homepage URL
Date: Sun, 17 Jan 2021 09:09:46 +0000
Message-ID: <109587.rc559101800@nixpkgs.nixlore.dev>
In-Reply-To: <109587.patch.7d886df96da9@nixpkgs.nixlore.dev>
References: <109587@nixpkgs.nixlore.dev> <109587.patch.7d886df96da9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109587#discussion_r559101800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/djvu2pdf/default.nix b/pkgs/tools/typesetting/djvu2pdf/default.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
>  
>    meta = {
>      description = "Convert DjVu files to PDF files";
> -    homepage = "https://0x2a.at/s/projects/djvu2pdf";
> +    homepage = "https://0x2a.at/site/projects/djvu2pdf/";
>      license = lib.licenses.gpl2;
>      platforms = lib.platforms.all;
>      inherit version;

```suggestion
```

Also I think that is deprecated. Please correct me if not.
