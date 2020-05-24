From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Sun, 24 May 2020 11:22:13 +0000
Message-ID: <88767.rc429626010@nixpkgs.nixlore.dev>
In-Reply-To: <88767.patch.683e9e4ab5e4@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.patch.683e9e4ab5e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r429626010
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  postInstall = ''
> +    ${glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Wayland compositor for mobile phones like the Librem 5";
> +    homepage = https://source.puri.sm/Librem5/phoc;

Please use quotes for URLs (as per RFC45)
