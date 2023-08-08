From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: autocommit updates
Date: Tue, 08 Aug 2023 22:29:16 +0000
Message-ID: <247240.rc1287753638@nixpkgs.nixlore.dev>
In-Reply-To: <247240.patch.a56241ed7b80@nixpkgs.nixlore.dev>
References: <247240@nixpkgs.nixlore.dev> <247240.patch.a56241ed7b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247240#discussion_r1287753638
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/update_ides.py b/pkgs/applications/editors/jetbrains/update_ides.py
> @@ -101,6 +105,27 @@ def update_products(products):
>      json.dump(versions, versions_file, indent=2)
>      versions_file.write("\n")
>  
> +if len(toVersions) == 0:

```suggestion
if len(toVersions) == "":
```
