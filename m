From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pdfstudio: merge with package pdfstudioviewer
Date: Mon, 24 Jan 2022 11:19:34 +0000
Message-ID: <156274.rc790646439@nixpkgs.nixlore.dev>
In-Reply-To: <156274.patch.f21c2d7b3485@nixpkgs.nixlore.dev>
References: <156274@nixpkgs.nixlore.dev> <156274.patch.f21c2d7b3485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156274#discussion_r790646439
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
> @@ -1,87 +1,37 @@
> [...]
> -    mainProgram = pname;
> -    maintainers = [ maintainers.pwoelfel ];
> +  pdfstudioviewer = pkgs.callPackage ./common.nix rec {
> +    pname = program;
> +    year = "2021";
> +    version = "${year}.1.2";
> +    desktopName = "PDF Studio Viewer";
> +    extraBuildInputs = [ ];

```suggestion
```
