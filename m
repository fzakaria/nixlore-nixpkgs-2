From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-subtitles: init at 1.7.2
Date: Fri, 21 Aug 2020 07:14:26 +0000
Message-ID: <95098.rc474457296@nixpkgs.nixlore.dev>
In-Reply-To: <95098.rc473246703@nixpkgs.nixlore.dev>
References: <95098@nixpkgs.nixlore.dev> <95098.rc473246703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95098#discussion_r474457296
X-GitHub-Login: dasj19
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

Applied. It is `gpl2Only`.
