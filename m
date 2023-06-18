From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: add licensing information
Date: Sun, 18 Jun 2023 20:53:40 +0000
Message-ID: <238456.rc1233376935@nixpkgs.nixlore.dev>
In-Reply-To: <238456.rc1233366614@nixpkgs.nixlore.dev>
References: <238456@nixpkgs.nixlore.dev> <238456.rc1233366614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238456#discussion_r1233376935
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
> @@ -36,6 +36,35 @@ $a}
> [...]
> +        s/"gfl"/"lppl13c"/g       # https://www.ctan.org/license/gfl
> +        s/"gfsl"/"lppl13a"/g      # https://www.ctan.org/license/gfsl
> +        s/"gpl1?"/"gpl1Only"/g
> +        s/"gpl2\+"/"gpl2Plus"/g
> +        s/"gpl3\+"/"gpl3Plus"/g
> +        s/"lgpl"/"lgpl2"/g
> +        s/"lgpl2\.1"/"lgpl21"/g
> +        s/"lppl"/"lppl1"/g

Mh, [Fedora](https://packages.fedoraproject.org/pkgs/texlive/texlive-12many/) uses lppl-1.3c for 12many. Picking the newest version if the version isn't specified is probably the most reasonable approach. Similarly, the lppl website (but not the license text) says „If a work refers to LPPL 1.3 as its license (like the example above) this is interpreted as the latest version of the 1.3 license, i.e., version 1.3c“. The differences between the versions also appear to be minimal.
