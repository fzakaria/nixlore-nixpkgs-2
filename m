From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lychee: init at 0.5.0
Date: Fri, 19 Mar 2021 09:15:12 +0000
Message-ID: <116797.rc597516388@nixpkgs.nixlore.dev>
In-Reply-To: <116797.patch.f67c929ab241@nixpkgs.nixlore.dev>
References: <116797@nixpkgs.nixlore.dev> <116797.patch.f67c929ab241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116797#discussion_r597516388
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3919,6 +3919,8 @@ in
>  
>    kramdown-asciidoc = callPackage ../tools/typesetting/kramdown-asciidoc { };
>  
> +  lychee = callPackage ../tools/networking/lychee {};

```suggestion
  lychee = callPackage ../tools/networking/lychee { };
```
