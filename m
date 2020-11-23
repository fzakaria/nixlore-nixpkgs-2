From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrcp: renamed from qr-filetransfer, unstable-2018-10-22 -> 0.6.4
Date: Mon, 23 Nov 2020 09:26:37 +0000
Message-ID: <98494.rc528564508@nixpkgs.nixlore.dev>
In-Reply-To: <98494.patch.a32af20cdfaa@nixpkgs.nixlore.dev>
References: <98494@nixpkgs.nixlore.dev> <98494.patch.a32af20cdfaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98494#discussion_r528564508
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6523,7 +6523,9 @@ in
>  
>    qshowdiff = callPackage ../tools/text/qshowdiff { };
>  
> -  qr-filetransfer = callPackage ../tools/networking/qr-filetransfer { };
> +  qrcp = callPackage ../tools/networking/qrcp { };
> +
> +  qr-filetransfer = throw ''"qr-filetransfer" has been renamed to "qrcp"'';

This belongs into the alias.nix file.
