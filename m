From: "nilp0inter" <nilp0inter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiimms-iso-tools: init at 3.02a
Date: Wed, 17 Jun 2020 11:48:21 +0000
Message-ID: <90324.rc441485135@nixpkgs.nixlore.dev>
In-Reply-To: <90324.rc441324268@nixpkgs.nixlore.dev>
References: <90324@nixpkgs.nixlore.dev> <90324.rc441324268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90324#discussion_r441485135
X-GitHub-Login: nilp0inter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/wiimms-iso-tools/default.nix b/pkgs/tools/filesystems/wiimms-iso-tools/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    patchShebangs install.sh
> +    ./install.sh --no-sudo
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://wit.wiimm.de";
> +    description = "A set of command line tools to manipulate Wii and GameCube ISO images and WBFS containers";
> +    license = licenses.gpl2;

Good point.  I tried building it on macOs and it fails due to missing `fuse` libraries... so linux it is.
