From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-subtitles: init at 1.7.2
Date: Wed, 19 Aug 2020 18:46:06 +0000
Message-ID: <95098.rc473246703@nixpkgs.nixlore.dev>
In-Reply-To: <95098.patch.6d693982a76d@nixpkgs.nixlore.dev>
References: <95098@nixpkgs.nixlore.dev> <95098.patch.6d693982a76d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95098#discussion_r473246703
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-subtitles/default.nix b/pkgs/applications/video/gnome-subtitles/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +        --prefix LD_LIBRARY_PATH : "${libPath}"
> +      )
> +    '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Subtitle editor for the GNOME desktop";
> +    homepage = "http://gnomesubtitles.org/";
> +    license = licenses.gpl2;

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
