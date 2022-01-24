From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pdfstudio: merge with package pdfstudioviewer
Date: Mon, 24 Jan 2022 11:27:41 +0000
Message-ID: <156274.rc790652235@nixpkgs.nixlore.dev>
In-Reply-To: <156274.patch.44dc7f94f58c@nixpkgs.nixlore.dev>
References: <156274@nixpkgs.nixlore.dev> <156274.patch.44dc7f94f58c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156274#discussion_r790652235
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/common.nix b/pkgs/applications/misc/pdfstudio/common.nix
> @@ -0,0 +1,98 @@
> [...]
> +    mkdir -p "$out/share/pixmaps"
> +    ln -s ${thisPackage}/share/applications/*.desktop "$out/share/applications/"
> +    ln -s ${thisPackage}/share/pixmaps/*.png "$out/share/pixmaps/"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.qoppa.com/${pname}/";
> +    description = "An easy to use, full-featured PDF editing software";

I think we should add a `longDescription` entry, explaining the difference between these (meta-wise) identical packages.
