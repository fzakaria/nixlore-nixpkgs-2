From: "masipcat" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Sun, 24 May 2020 15:54:36 +0000
Message-ID: <88767.rc429650241@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc429632333@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc429632333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r429650241
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -0,0 +1,147 @@
> [...]
> +    domain = "gitlab.gnome.org";
> +    owner = "GNOME";
> +    repo = "libgnome-volume-control";
> +    rev = "ae1a34aafce7026b8c0f65a43c9192d756fe1057";
> +    sha256 = "0a4qh5pgyjki904qf7qmvqz2ksxb0p8xhgl2aixfbhixn0pw6saw";
> +  };
> +
> +  osk_desktop = writeText "sm.puri.OSK0.desktop" ''

This is done here: https://github.com/NixOS/nixpkgs/pull/88767/files#diff-a7096594c619c50c00985ad768558e00R133 Is there a better way to do it I'm not aware of?
