From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pdfstudio: merge with package pdfstudioviewer
Date: Mon, 24 Jan 2022 11:29:09 +0000
Message-ID: <156274.rc790653317@nixpkgs.nixlore.dev>
In-Reply-To: <156274.patch.f21c2d7b3485@nixpkgs.nixlore.dev>
References: <156274@nixpkgs.nixlore.dev> <156274.patch.f21c2d7b3485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156274#discussion_r790653317
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
> @@ -1,87 +1,37 @@
> [...]
> -  meta = with lib; {
> -    homepage = "https://www.qoppa.com/pdfstudio/";
> -    description = "An easy to use, full-featured PDF editing software";
> -    license = licenses.unfree;
> -    platforms = platforms.linux;
> -    mainProgram = pname;
> -    maintainers = [ maintainers.pwoelfel ];
> +  pdfstudioviewer = pkgs.callPackage ./common.nix rec {

```suggestion
  pdfstudioviewer = callPackage ./common.nix rec {
```
