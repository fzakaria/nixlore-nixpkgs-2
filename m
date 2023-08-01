From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.6 -> 0.6.27
Date: Tue, 01 Aug 2023 20:21:05 +0000
Message-ID: <245680.rc1281114850@nixpkgs.nixlore.dev>
In-Reply-To: <245680.patch.c4ee3d504af9@nixpkgs.nixlore.dev>
References: <245680@nixpkgs.nixlore.dev> <245680.patch.c4ee3d504af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245680#discussion_r1281114850
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/nuclear/default.nix b/pkgs/applications/audio/nuclear/default.nix
> @@ -1,32 +1,34 @@
> [...]
>    src = fetchurl {
> -    url = "https://github.com/nukeop/nuclear/releases/download/v${version}/${name}.AppImage";
> -    sha256 = "0c1335m76fv0wfbk07s8r6ln7zbmlqd66052gqfisakl8a1aafl6";
> +    url = "https://github.com/nukeop/nuclear/releases/download/v${version}/${name}-v${version}.AppImage";
> +    sha256 = "sha256-vCtGuId2yMVIQrMZcjN1i2buV4sah2qKupbr4LhqMbA=";
>    };
>  
>    appimageContents = appimageTools.extract { inherit name src; };

```suggestion
  appimageContents = appimageTools.extract { inherit pname src; };
```
