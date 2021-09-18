From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocrmypdf: move to python3Packages
Date: Sat, 18 Sep 2021 22:07:45 +0000
Message-ID: <138463.rc711647124@nixpkgs.nixlore.dev>
In-Reply-To: <138463.patch.4c268ee2ccb7@nixpkgs.nixlore.dev>
References: <138463@nixpkgs.nixlore.dev> <138463.patch.4c268ee2ccb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138463#discussion_r711647124
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ng/default.nix b/pkgs/applications/office/paperless-ng/default.nix
> @@ -5,7 +5,6 @@
>  , ghostscript
>  , imagemagick
>  , jbig2enc
> -, ocrmypdf

Does paperless-ng still work without ocrmypdf? I haven't used it in a while (and it seems to fail to build anyway), but seems worth checking with users if there are any left.
