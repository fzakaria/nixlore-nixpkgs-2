From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pdfstudio/pdfstudioviewer: improve package naming schemes and add/uprade to 2022.0.2
Date: Fri, 09 Sep 2022 09:39:01 +0000
Message-ID: <189813.rc966845142@nixpkgs.nixlore.dev>
In-Reply-To: <189813@nixpkgs.nixlore.dev>
References: <189813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189813#discussion_r966845142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
> @@ -1,42 +1,68 @@
> [...]
>      '';
> -    extraBuildInputs = [
> -      libgccjit #for libstdc++.so.6 and libgomp.so.1
> -    ];
>      src = fetchurl {
> -      url = makeurl { inherit pname year version; };
> -      sha256 = "sha256-wQgVWz2kS+XkrqvCAUishizfDrCwGyVDAAU4Yzj4uYU=";
> +      url = "https://download.qoppa.com/pdfstudioviewer/PDFStudioViewer_linux64.deb";

```suggestion
      url = "https://web.archive.org/web/20220909093140/https://download.qoppa.com/pdfstudioviewer/PDFStudioViewer_linux64.deb";
```
