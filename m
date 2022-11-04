From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlcopyeditor: 1.2.1.3 -> 1.3.1.0
Date: Fri, 04 Nov 2022 00:20:56 +0000
Message-ID: <195877.rc1013504780@nixpkgs.nixlore.dev>
In-Reply-To: <195877.patch.b9efaafce142@nixpkgs.nixlore.dev>
References: <195877@nixpkgs.nixlore.dev> <195877.patch.b9efaafce142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195877#discussion_r1013504780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/xmlcopyeditor/default.nix b/pkgs/applications/editors/xmlcopyeditor/default.nix
> @@ -1,28 +1,29 @@
> [...]
>  
>  stdenv.mkDerivation rec {
>    pname = "xmlcopyeditor";
> -  version = "1.2.1.3";
> +  version = "1.3.0.0";
>  
>    src = fetchurl {
>      name = "${pname}-${version}.tar.gz";

```suggestion
```
this is redundant
