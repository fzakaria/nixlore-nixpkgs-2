From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: use qt515
Date: Tue, 15 Sep 2020 08:38:54 +0000
Message-ID: <97586.rc488489925@nixpkgs.nixlore.dev>
In-Reply-To: <97586.rc487842915@nixpkgs.nixlore.dev>
References: <97586@nixpkgs.nixlore.dev> <97586.rc487842915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97586#discussion_r488489925
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9,16 +9,13 @@
>  { pkgs
>  , stdenv
>  , python
> +, qt5
> +, libsForQt5

I don't know, I tried a bunch of them and they all seemed fine (except for inkcut).

Personally I like the change and think we should fix any packages that might have been broken by this, but I guess it's hard to find out which are?
