From: "ewok-old" <ewok-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xkb-switch-i3: init at 1.8.1
Date: Sun, 27 Dec 2020 15:44:40 +0000
Message-ID: <107579.rc549127834@nixpkgs.nixlore.dev>
In-Reply-To: <107579.rc549049189@nixpkgs.nixlore.dev>
References: <107579@nixpkgs.nixlore.dev> <107579.rc549049189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107579#discussion_r549127834
X-GitHub-Login: ewok-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xkb-switch-i3/default.nix b/pkgs/tools/X11/xkb-switch-i3/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake pkg-config ];
> +  buildInputs = [ i3 jsoncpp libsigcxx libX11 libxkbfile ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Switch your X keyboard layouts from the command line(i3 edition)";
> +    homepage = "https://github.com/Zebradil/xkb-switch-i3";
> +    license = licenses.gpl3;

Updated, thx!
