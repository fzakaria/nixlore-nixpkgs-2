From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qrcp: renamed from qr-filetransfer, unstable-2018-10-22 -> 0.6.4
Date: Wed, 02 Dec 2020 15:50:16 +0000
Message-ID: <98494.rc534274866@nixpkgs.nixlore.dev>
In-Reply-To: <98494.rc528564508@nixpkgs.nixlore.dev>
References: <98494@nixpkgs.nixlore.dev> <98494.rc528564508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98494#discussion_r534274866
X-GitHub-Login: fgaz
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

Right, done.
