From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] CloudCompare, pdal, libe57format, MeshLabXML
Date: Thu, 25 Jun 2020 22:38:25 +0000
Message-ID: <91523.rc445876600@nixpkgs.nixlore.dev>
In-Reply-To: <91523.patch.75c7f58507bb@nixpkgs.nixlore.dev>
References: <91523@nixpkgs.nixlore.dev> <91523.patch.75c7f58507bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91523#discussion_r445876600
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4587,6 +4587,8 @@ in {
>  
>    mesonpep517 = callPackage ../development/python-modules/mesonpep517 { };
>  
> +  MeshLabXML = callPackage ../development/python-modules/MeshLabXML { };

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines https://www.python.org/dev/peps/pep-0503/#normalized-names
```suggestion
  meshlabxml = callPackage ../development/python-modules/meshlabxml { };
```
