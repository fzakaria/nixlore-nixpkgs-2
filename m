From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.plantuml-markdown: init at 3.6.2
Date: Fri, 29 Jul 2022 14:36:36 +0000
Message-ID: <183637.rc933338844@nixpkgs.nixlore.dev>
In-Reply-To: <183637.patch.a6f9b166fd8a@nixpkgs.nixlore.dev>
References: <183637@nixpkgs.nixlore.dev> <183637.patch.a6f9b166fd8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183637#discussion_r933338844
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6775,6 +6775,8 @@ in {
>  
>    plantuml = callPackage ../development/python-modules/plantuml { };
>  
> +  plantuml-markdown = callPackage ../development/python-modules/plantuml-markdown { };

```suggestion
  plantuml-markdown = callPackage ../development/python-modules/plantuml-markdown { 
    inherit (pkgs) plantuml;
  };
```
