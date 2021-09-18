From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocrmypdf: move to python3Packages
Date: Sat, 18 Sep 2021 22:42:21 +0000
Message-ID: <138463.rc711650504@nixpkgs.nixlore.dev>
In-Reply-To: <138463.rc711647124@nixpkgs.nixlore.dev>
References: <138463@nixpkgs.nixlore.dev> <138463.rc711647124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138463#discussion_r711650504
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

agh, sorry, this came out more snide than I intended: I'd been using paperless-ng a while ago, and got a bit frustrated with how often its build broke, so I switched away to docspell. It's very possible there are people using it!
