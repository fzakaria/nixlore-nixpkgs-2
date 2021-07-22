From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fossil: 2.14 -> 2.15.1
Date: Thu, 22 Jul 2021 14:34:43 +0000
Message-ID: <120700.rc674859041@nixpkgs.nixlore.dev>
In-Reply-To: <120700.patch.c4a1368151d4@nixpkgs.nixlore.dev>
References: <120700@nixpkgs.nixlore.dev> <120700.patch.c4a1368151d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120700#discussion_r674859041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/fossil/default.nix b/pkgs/applications/version-management/fossil/default.nix
> @@ -15,15 +15,15 @@
> [...]
> -  version = "2.14";
> +  version = "2.15.1";
>  
>    src = fetchurl {
>      urls =
>        [
>          "https://www.fossil-scm.org/index.html/uv/fossil-src-${version}.tar.gz"
>        ];

```suggestion
    url = "https://www.fossil-scm.org/index.html/uv/fossil-src-${version}.tar.gz";
```
