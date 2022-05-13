From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {teamviewer, pygtk}: set outputs to reduce runtime closure
Date: Fri, 13 May 2022 18:43:06 +0000
Message-ID: <171640.rc872687662@nixpkgs.nixlore.dev>
In-Reply-To: <171640.patch.db228fed7813@nixpkgs.nixlore.dev>
References: <171640@nixpkgs.nixlore.dev> <171640.patch.db228fed7813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171640#discussion_r872687662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -30,6 +30,7 @@
>  , aalib
>  , shared-mime-info
>  , python2
> +, python2Packages

```suggestion
```
