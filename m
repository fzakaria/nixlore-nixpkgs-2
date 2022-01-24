From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pdfstudio: merge with package pdfstudioviewer
Date: Mon, 24 Jan 2022 22:22:24 +0000
Message-ID: <156274.rc791199020@nixpkgs.nixlore.dev>
In-Reply-To: <156274.rc790652235@nixpkgs.nixlore.dev>
References: <156274@nixpkgs.nixlore.dev> <156274.rc790652235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156274#discussion_r791199020
X-GitHub-Login: PhilippWoelfel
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

Done.
