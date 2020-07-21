From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ImageExifTool: 11.85 -> 12.00
Date: Tue, 21 Jul 2020 17:27:44 +0000
Message-ID: <93555.rc458267147@nixpkgs.nixlore.dev>
In-Reply-To: <93555.patch.fe9623affb1f@nixpkgs.nixlore.dev>
References: <93555@nixpkgs.nixlore.dev> <93555.patch.fe9623affb1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93555#discussion_r458267147
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -9867,11 +9867,11 @@ let
> [...]
>      pname = "Image-ExifTool";
> -    version = "11.85";
> +    version = "12.00";
>  
>      src = fetchurl {
> -      url = "https://exiftool.org/Image-ExifTool-11.85.tar.gz";
> -      sha256 = "15zqm0ly2b3paqg0ym44ib2mvh6k18a9q5rvdirwipqa127al2lb";
> +      url = "https://exiftool.org/Image-ExifTool-12.00.tar.gz";

```suggestion
      url = "mirror://cpan/authors/id/E/EX/EXIFTOOL/Image-ExifTool-12.00.tar.gz";
```
