From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-subtitles: init at 1.7.2
Date: Fri, 30 Apr 2021 16:43:32 +0000
Message-ID: <95098.rc624016905@nixpkgs.nixlore.dev>
In-Reply-To: <95098.patch.6d693982a76d@nixpkgs.nixlore.dev>
References: <95098@nixpkgs.nixlore.dev> <95098.patch.6d693982a76d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95098#discussion_r624016905
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-subtitles/default.nix b/pkgs/applications/video/gnome-subtitles/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  preConfigure = ''
> +    intltoolize
> +  '';
> +
> +  # The unreleased master branch looks after libenchant2 by default.
> +  # So this would not be needed in the next release.
> +  prePatch = ''
> +    substituteInPlace src/GnomeSubtitles/Execution/gnome-subtitles.exe.config \

Does this patch apply? https://gitlab.gnome.org/GNOME/gnome-subtitles/-/commit/bae6f6d853c70ede461440ce8002913ea1472089
