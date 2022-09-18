From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: usability improvements and cleanup
Date: Sun, 18 Sep 2022 21:10:12 +0000
Message-ID: <191718.rc973775644@nixpkgs.nixlore.dev>
In-Reply-To: <191718.patch.625b947cb5ff@nixpkgs.nixlore.dev>
References: <191718@nixpkgs.nixlore.dev> <191718.patch.625b947cb5ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191718#discussion_r973775644
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/appimagetools.section.md b/doc/builders/images/appimagetools.section.md
> @@ -28,21 +28,29 @@ Note how the type 1 AppImage is described as an `ISO 9660 CD-ROM filesystem`, an
> [...]
> +  '';
>  }
>  ```
>  
> -- `name` specifies the name of the resulting image.
> +- `name` specifies the name of the resulting image. Note that `pname` and `version` can be specified instead as well.
>  - `src` specifies the AppImage file to extract.
> +- `extraInstall` specifies extra commands used for the install phase. It allows you to reference the contents of the extracted appimage using a function argument, as shown in the example.

```suggestion
- `extraInstall` specifies extra commands used for the install phase.

   It allows you to reference the contents of the extracted appimage using a function argument, as shown in the example.

```
