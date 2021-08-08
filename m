From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshcentral: 0.8.87 -> 0.8.98
Date: Sun, 08 Aug 2021 10:04:22 +0000
Message-ID: <133086.rc684748933@nixpkgs.nixlore.dev>
In-Reply-To: <133086.patch.a443496e847c@nixpkgs.nixlore.dev>
References: <133086@nixpkgs.nixlore.dev> <133086.patch.a443496e847c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133086#discussion_r684748933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/meshcentral/default.nix b/pkgs/tools/admin/meshcentral/default.nix
> @@ -1,10 +1,10 @@
> [...]
>  yarn2nix-moretea.mkYarnPackage rec {
> -  version = "0.8.87";
> +  version = "0.8.98";
>  
>    src = fetchzip {
> -    url = "https://registry.npmjs.org/meshcentral/-/meshcentral-0.8.87.tgz";
> -    sha256 = "1jb65pvbld83mdjdb4f4z2brqsdh3b1mvnjdhbllcsn35m705cp5";
> +    url = "https://registry.npmjs.org/meshcentral/-/meshcentral-0.8.98.tgz";

```suggestion
    url = "https://registry.npmjs.org/meshcentral/-/meshcentral-${version}.tgz";
```
