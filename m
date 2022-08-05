From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libguestfs: 1.48.0 -> 1.48.4
Date: Fri, 05 Aug 2022 17:40:53 +0000
Message-ID: <185015.rc939032624@nixpkgs.nixlore.dev>
In-Reply-To: <185015.patch.a567b45ef618@nixpkgs.nixlore.dev>
References: <185015@nixpkgs.nixlore.dev> <185015.patch.a567b45ef618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185015#discussion_r939032624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libguestfs/default.nix b/pkgs/development/libraries/libguestfs/default.nix
> @@ -1,37 +1,95 @@
> [...]
>  , appliance ? null
> -, javaSupport ? false, jdk ? null }:
> +, javaSupport ? false
> +, jdk ? null
> +}:
>  
>  assert appliance == null || lib.isDerivation appliance;
>  assert javaSupport -> jdk != null;

```suggestion
```
