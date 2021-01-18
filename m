From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpi-imager: init at 1.5
Date: Mon, 18 Jan 2021 17:19:30 +0000
Message-ID: <109736.rc559710150@nixpkgs.nixlore.dev>
In-Reply-To: <109736.rc559504066@nixpkgs.nixlore.dev>
References: <109736@nixpkgs.nixlore.dev> <109736.rc559504066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109736#discussion_r559710150
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rpi-imager/default.nix b/pkgs/tools/misc/rpi-imager/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [
> +    curl
> +    libarchive
> +    util-linux
> +  ] ++ ( with qt5; [
> +    qtbase

Yep, my mistake, sorry!
