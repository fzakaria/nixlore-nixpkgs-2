From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocrmypdf: move to python3Packages
Date: Sat, 18 Sep 2021 22:59:06 +0000
Message-ID: <138463.rc711651965@nixpkgs.nixlore.dev>
In-Reply-To: <138463.rc711647124@nixpkgs.nixlore.dev>
References: <138463@nixpkgs.nixlore.dev> <138463.rc711647124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138463#discussion_r711651965
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ng/default.nix b/pkgs/applications/office/paperless-ng/default.nix
> @@ -5,7 +5,6 @@
>  , ghostscript
>  , imagemagick
>  , jbig2enc
> -, ocrmypdf

Paperless-ng will still use `ocrmypdf`, just from `python3Packages`.
