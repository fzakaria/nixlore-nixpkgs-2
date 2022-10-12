From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddrescueview: 0.4alpha4 -> 0.4.5
Date: Wed, 12 Oct 2022 18:48:37 +0000
Message-ID: <195580.rc993793878@nixpkgs.nixlore.dev>
In-Reply-To: <195580.patch.1355d822b4be@nixpkgs.nixlore.dev>
References: <195580@nixpkgs.nixlore.dev> <195580.patch.1355d822b4be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195580#discussion_r993793878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ddrescueview/default.nix b/pkgs/tools/system/ddrescueview/default.nix
> @@ -1,18 +1,16 @@
> [...]
>  
>    src = fetchurl {
> -    name = "ddrescueview-${versionBase}${versionSuffix}.tar.xz";
> -    url = "mirror://sourceforge/ddrescueview/ddrescueview-source-${versionBase}~${versionSuffix}.tar.xz";
> -    sha256 = "0v159nlc0lrqznbbwi7zda619is5h2rjk55gz6cl807j0kd19ycc";
> +    name = "ddrescueview-${version}.tar.xz";
> +    url =
> +      "mirror://sourceforge/ddrescueview/ddrescueview-source-${version}.tar.xz";

```suggestion
    url = "mirror://sourceforge/ddrescueview/ddrescueview-source-${version}.tar.xz";
```
