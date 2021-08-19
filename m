From: "ilmari-lauhakangas" <ilmari-lauhakangas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libreoffice: xdg-open-brief.patch not needed for 7.2
Date: Thu, 19 Aug 2021 15:19:38 +0000
Message-ID: <134776.rc692217708@nixpkgs.nixlore.dev>
In-Reply-To: <134776.rc692009393@nixpkgs.nixlore.dev>
References: <134776@nixpkgs.nixlore.dev> <134776.rc692009393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134776#discussion_r692217708
X-GitHub-Login: ilmari-lauhakangas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -92,9 +90,6 @@ in (mkDrv rec {
>      libs = list:
>        lib.concatMapStringsSep " " (e: "-L${lib.getLib e}/lib") list;
>    in ''
> -    substituteInPlace shell/source/unix/exec/shellexec.cxx \
> -      --replace /usr/bin/xdg-open ${if kdeIntegration then "kde-open5" else "xdg-open"}

Sorry, I just don't know what you are referring to :)
