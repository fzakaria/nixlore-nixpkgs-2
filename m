From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] edit: 20160425 -> 20180228 and fix darwin build
Date: Wed, 03 Mar 2021 18:59:19 +0000
Message-ID: <114857.rc586698480@nixpkgs.nixlore.dev>
In-Reply-To: <114857.patch.dda5a4ebfd2d@nixpkgs.nixlore.dev>
References: <114857@nixpkgs.nixlore.dev> <114857.patch.dda5a4ebfd2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114857#discussion_r586698480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/edit/default.nix b/pkgs/applications/editors/edit/default.nix
> @@ -2,39 +2,31 @@
> [...]
> -    mkdir -p $out/bin/
> -    cp obj/edit $out/bin/edit
> +    install -Dm755 obj/edit -t $out/bin
>    '';
>  
>    meta = with lib; {
>      description = "A relaxing mix of Vi and ACME";
>      homepage = "http://c9x.me/edit";

```suggestion
    homepage = "https://c9x.me/edit";
```
