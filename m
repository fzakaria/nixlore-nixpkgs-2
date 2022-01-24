From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pdfstudio: merge with package pdfstudioviewer
Date: Mon, 24 Jan 2022 22:48:22 +0000
Message-ID: <156274.rc791214041@nixpkgs.nixlore.dev>
In-Reply-To: <156274.patch.f21c2d7b3485@nixpkgs.nixlore.dev>
References: <156274@nixpkgs.nixlore.dev> <156274.patch.f21c2d7b3485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156274#discussion_r791214041
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
> @@ -1,87 +1,42 @@
> [...]
> -    maintainers = [ maintainers.pwoelfel ];
> +  pdfstudioviewer = callPackage ./common.nix rec {
> +    pname = program;
> +    year = "2021";
> +    version = "${year}.1.2";
> +    desktopName = "PDF Studio Viewer";
> +    longDescription = ''
> +    PDF Studio Viewer is an easy to use, full-featured PDF editing software. This is the free edition. For the standard/pro edition, see the package pdfstudio.

Indentation:
```suggestion
      PDF Studio Viewer is an easy to use, full-featured PDF editing software. This is the free edition. For the standard/pro edition, see the package pdfstudio.
```
