From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.6 -> 0.6.27
Date: Wed, 02 Aug 2023 06:26:19 +0000
Message-ID: <245680.rc1281450481@nixpkgs.nixlore.dev>
In-Reply-To: <245680.patch.c4ee3d504af9@nixpkgs.nixlore.dev>
References: <245680@nixpkgs.nixlore.dev> <245680.patch.c4ee3d504af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245680#discussion_r1281450481
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/nuclear/default.nix b/pkgs/applications/audio/nuclear/default.nix
> @@ -1,21 +1,23 @@
> [...]
>  
> -  appimageContents = appimageTools.extract { inherit name src; };
> -in appimageTools.wrapType2 {
> -  inherit name src;
> +  appimageContents = appimageTools.extract { inherit pname src; };
> +in
> +appimageTools.wrapType2 {
> +  inherit pname src;

```suggestion
  inherit pname version src;
```
