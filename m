From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: use qt515
Date: Mon, 14 Sep 2020 11:32:50 +0000
Message-ID: <97586.rc487842915@nixpkgs.nixlore.dev>
In-Reply-To: <97586.patch.d2298c703e11@nixpkgs.nixlore.dev>
References: <97586@nixpkgs.nixlore.dev> <97586.patch.d2298c703e11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97586#discussion_r487842915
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

It looks like this updated *all* of python-packages to qt515 - I had to update inkcut to 515 to reflect this (#97971). 

It's possible that more of the changes in 22167ae45fb27fac1e6aec7d1bf6ce82516fcb12 can now be rolled back, but I tried a few and they don't seem to have the same problem inkcut had.
