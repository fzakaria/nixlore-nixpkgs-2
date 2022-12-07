From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mononoki: 1.3 -> 1.5
Date: Wed, 07 Dec 2022 01:17:24 +0000
Message-ID: <202217.rc1041649893@nixpkgs.nixlore.dev>
In-Reply-To: <202217.patch.a81be5fc7694@nixpkgs.nixlore.dev>
References: <202217@nixpkgs.nixlore.dev> <202217.patch.a81be5fc7694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202217#discussion_r1041649893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/mononoki/default.nix b/pkgs/data/fonts/mononoki/default.nix
> @@ -1,22 +1,26 @@
> [...]
> -  version = "1.3";
> -in fetchzip {
> -  name = "mononoki-${version}";
> +  version = "1.5";
> +  pname = "mononoki";
> +in
>  
> +fetchzip {

```suggestion
fetchzip {
  pname = "mononoki";
  version = "1.5";
```
fetchzip now understands pname+version
