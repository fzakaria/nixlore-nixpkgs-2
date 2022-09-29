From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: usability improvements and cleanup
Date: Thu, 29 Sep 2022 16:04:10 +0000
Message-ID: <191718.rc983736613@nixpkgs.nixlore.dev>
In-Reply-To: <191718.rc973775582@nixpkgs.nixlore.dev>
References: <191718@nixpkgs.nixlore.dev> <191718.rc973775582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191718#discussion_r983736613
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/appimagetools.section.md b/doc/builders/images/appimagetools.section.md
> @@ -28,21 +28,29 @@ Note how the type 1 AppImage is described as an `ISO 9660 CD-ROM filesystem`, an
> [...]
> +  extraInstall = appimageContents: ''
> +    cp -r ${appimageContents}/usr/share/icons $out/share
> +  '';
>  }
>  ```
>  
> -- `name` specifies the name of the resulting image.
> +- `name` specifies the name of the resulting image. Note that `pname` and `version` can be specified instead as well.

Good idea, I will switch over the other flags as well.
