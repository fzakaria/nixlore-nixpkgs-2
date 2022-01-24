From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pdfstudio: merge with package pdfstudioviewer
Date: Mon, 24 Jan 2022 11:20:36 +0000
Message-ID: <156274.rc790647254@nixpkgs.nixlore.dev>
In-Reply-To: <156274.patch.44dc7f94f58c@nixpkgs.nixlore.dev>
References: <156274@nixpkgs.nixlore.dev> <156274.patch.44dc7f94f58c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156274#discussion_r790647254
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/common.nix b/pkgs/applications/misc/pdfstudio/common.nix
> @@ -0,0 +1,98 @@
> +{ pname
> +, src
> +, year
> +, version
> +, desktopName
> +, pkgs

It's good practice not to bring `pkgs` into scope, but instead the packages you actually need.
```suggestion
, buildFHSUserEnv
```
