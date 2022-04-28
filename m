From: "bhootd" <bhootd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmousetool: init at 21.12.3
Date: Thu, 28 Apr 2022 04:59:24 +0000
Message-ID: <170594.rc860482400@nixpkgs.nixlore.dev>
In-Reply-To: <170594.rc859925733@nixpkgs.nixlore.dev>
References: <170594@nixpkgs.nixlore.dev> <170594.rc859925733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170594#discussion_r860482400
X-GitHub-Login: bhootd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kmousetool.nix b/pkgs/applications/kde/kmousetool.nix
> @@ -0,0 +1,35 @@
> [...]
> +mkDerivation {
> +  pname = "kmousetool";
> +  meta = {
> +    homepage = "https://github.com/KDE/kmousetool";
> +    description = "Program that clicks the mouse for you";
> +    license = with lib.licenses; [ gpl2 fdl12 ];
> +    maintainers = [ lib.maintainers.jayesh-bhoot ];
> +  };

Ok. I simply copied from https://raw.githubusercontent.com/NixOS/nixpkgs/master/pkgs/applications/kde/gwenview.nix. It seems convention must have changed since then.

The latest commit moves `meta` to the bottom.
