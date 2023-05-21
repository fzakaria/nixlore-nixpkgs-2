From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: use node18 + other fixes
Date: Sun, 21 May 2023 14:56:02 +0000
Message-ID: <233053.rc1199781262@nixpkgs.nixlore.dev>
In-Reply-To: <233053.patch.21cd3ea8b883@nixpkgs.nixlore.dev>
References: <233053@nixpkgs.nixlore.dev> <233053.patch.21cd3ea8b883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233053#discussion_r1199781262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/epgstation/default.nix b/pkgs/applications/video/epgstation/default.nix
> @@ -1,85 +1,91 @@
> [...]
> 
> -    postInstall = let
> +  postInstall =
> +    let
>        runtimeDeps = [ nodejs bash ];
>      in
>      ''
>        mkdir -p $out/{bin,libexec,share/doc/epgstation,share/man/man1}

```suggestion
      mkdir -p $out/{bin,libexec,share/doc/epgstation}
```
