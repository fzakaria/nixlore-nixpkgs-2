From: "alarsyo" <alarsyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocrmypdf: move to python3Packages
Date: Sat, 18 Sep 2021 22:28:24 +0000
Message-ID: <138463.rc711649114@nixpkgs.nixlore.dev>
In-Reply-To: <138463.rc711647124@nixpkgs.nixlore.dev>
References: <138463@nixpkgs.nixlore.dev> <138463.rc711647124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138463#discussion_r711649114
X-GitHub-Login: alarsyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ng/default.nix b/pkgs/applications/office/paperless-ng/default.nix
> @@ -5,7 +5,6 @@
>  , ghostscript
>  , imagemagick
>  , jbig2enc
> -, ocrmypdf

As far as I know this is still needed (see their [requirements](https://github.com/jonaswinkler/paperless-ng/blob/7bc8325df910ab57ed07849a3ce49a3011ba55b6/requirements.txt#L58)).

Did it use to work without that dependency?
