From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.easyScreenCast: init at unstable-2020-11-25
Date: Wed, 25 Nov 2020 12:48:54 +0000
Message-ID: <104888.rc530349068@nixpkgs.nixlore.dev>
In-Reply-To: <104888.patch.db6178b797de@nixpkgs.nixlore.dev>
References: <104888@nixpkgs.nixlore.dev> <104888.patch.db6178b797de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104888#discussion_r530349068
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/EasyScreenCast/default.nix b/pkgs/desktops/gnome-3/extensions/EasyScreenCast/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  makeFlags = [ "INSTALLBASE=$(out)/share/gnome-shell/extensions" ];
> +
> +  uuid = "EasyScreenCast@iacopodeenosee.gmail.com";
> +
> +  meta = with stdenv.lib; {
> +    description = "Simplifies the use of the video recording function integrated in gnome shell";
> +    homepage = "https://github.com/EasyScreenCast/EasyScreenCast";
> +    license = licenses.gpl2;

`gpl2` is unclear, use `gpl2Plus` or `gpl2Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
