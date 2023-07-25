From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-fresh: strip away BUILDCONFIG, reduce runtime closure size by ~20%
Date: Tue, 25 Jul 2023 12:32:54 +0000
Message-ID: <245361.rc1273461978@nixpkgs.nixlore.dev>
In-Reply-To: <245361.patch.408ece7d3d5b@nixpkgs.nixlore.dev>
References: <245361@nixpkgs.nixlore.dev> <245361.patch.408ece7d3d5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245361#discussion_r1273461978
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/0001-Strip-away-BUILDCONFIG.patch b/pkgs/applications/office/libreoffice/0001-Strip-away-BUILDCONFIG.patch
> @@ -0,0 +1,32 @@
> [...]
> +--- a/desktop/source/lib/init.cxx
> ++++ b/desktop/source/lib/init.cxx
> +@@ -7097,7 +7097,7 @@ static char* lo_getVersionInfo(SAL_UNUSED_PARAMETER LibreOfficeKit* /*pThis*/)
> +         "\"ProductVersion\": \"%PRODUCTVERSION\", "
> +         "\"ProductExtension\": \"%PRODUCTEXTENSION\", "
> +         "\"BuildId\": \"%BUILDID\", "
> +-        "\"BuildConfig\": \""  BUILDCONFIG  "\" "
> ++        "\"BuildConfig\": \""  "\" "

Can we add some informational text here for the wondering.
