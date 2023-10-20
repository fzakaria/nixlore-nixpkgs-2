From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] man-pages: 5.13 -> 6.05, update build process
Date: Fri, 20 Oct 2023 08:45:53 +0000
Message-ID: <260065.rc1366672345@nixpkgs.nixlore.dev>
In-Reply-To: <260065.patch.60f431e0b189@nixpkgs.nixlore.dev>
References: <260065@nixpkgs.nixlore.dev> <260065.patch.60f431e0b189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260065#discussion_r1366672345
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/documentation/man-pages/default.nix b/pkgs/data/documentation/man-pages/default.nix
> @@ -1,15 +1,34 @@
> [...]
>    pname = "man-pages";
> -  version = "5.13";
> +  version = "6.05";
>  
>    src = fetchurl {
>      url = "mirror://kernel/linux/docs/man-pages/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-YU2uPv59/UgJhnY6KiqBeSFQMqWkUmwL5eiZol8Ja4s=";
> +    sha256 = "sha256-ibFEXP4uPei9E5dYx48Is3gTz/IXufscjfVf2UB4daY=";

```suggestion
    hash = "sha256-ibFEXP4uPei9E5dYx48Is3gTz/IXufscjfVf2UB4daY=";
```
