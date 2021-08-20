From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jinja2-git: init at 1.1.0
Date: Fri, 20 Aug 2021 14:09:21 +0000
Message-ID: <134889.rc692976879@nixpkgs.nixlore.dev>
In-Reply-To: <134889.patch.67e9a1311511@nixpkgs.nixlore.dev>
References: <134889@nixpkgs.nixlore.dev> <134889.patch.67e9a1311511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134889#discussion_r692976879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3730,6 +3730,8 @@ in {
>  
>    jinja2 = callPackage ../development/python-modules/jinja2 { };
>  
> +  jinja2_git = callPackage ../development/python-modules/jinja2_git { };

```suggestion
  jinja2-git = callPackage ../development/python-modules/jinja2-git { };
```
