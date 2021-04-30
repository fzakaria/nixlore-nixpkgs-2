From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-subtitles: init at 1.7.2
Date: Fri, 30 Apr 2021 16:43:57 +0000
Message-ID: <95098.rc624017104@nixpkgs.nixlore.dev>
In-Reply-To: <95098.rc473249784@nixpkgs.nixlore.dev>
References: <95098@nixpkgs.nixlore.dev> <95098.rc473249784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95098#discussion_r624017104
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-subtitles/default.nix b/pkgs/applications/video/gnome-subtitles/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +        glib
> +        gnome3.gtk
> +      ];
> +    in
> +    ''
> +      gappsWrapperArgs+=(
> +        --prefix MONO_PATH : "${gtk-sharp-3_0}/lib/mono/gtk-sharp-3.0"
> +        --prefix LD_LIBRARY_PATH : "${libPath}"

Maybe try absolute paths in target?
