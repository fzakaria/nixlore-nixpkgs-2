From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogs: 0.11.91 -> 0.12.3
Date: Wed, 25 Nov 2020 00:10:57 +0000
Message-ID: <102061.rc530024838@nixpkgs.nixlore.dev>
In-Reply-To: <102061.patch.5c87a6b8ea7e@nixpkgs.nixlore.dev>
References: <102061@nixpkgs.nixlore.dev> <102061.patch.5c87a6b8ea7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102061#discussion_r530024838
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gogs/default.nix b/pkgs/applications/version-management/gogs/default.nix
> @@ -34,18 +35,17 @@ buildGoPackage rec {
> [...]
> +  # outputs = [ "out" "data" ];
> +  outputs = [ "out" ];
>  
>    postInstall = ''
> -    mkdir $data
> -    cp -R $src/{public,templates} $data
> +    # mkdir $data
> +    # cp -R $src/{public,templates} $data

```suggestion
```
