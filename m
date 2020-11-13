From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jstest-gtk: init at master
Date: Fri, 13 Nov 2020 15:04:34 +0000
Message-ID: <103687.rc523007708@nixpkgs.nixlore.dev>
In-Reply-To: <103687.patch.307d94e0e03c@nixpkgs.nixlore.dev>
References: <103687@nixpkgs.nixlore.dev> <103687.patch.307d94e0e03c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103687#discussion_r523007708
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/jstest-gtk/default.nix b/pkgs/tools/misc/jstest-gtk/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    description = "A simple joystick tester based on Gtk+";
> +    longDescription = ''
> +      It provides you with a list of attached joysticks, a way to display which
> +      buttons and axis are pressed, a way to remap axis and buttons and a way
> +      to calibrate your joystick.    
> +    '';
> +    homepage = "https://jstest-gtk.gitlab.io/";
> +    license = licenses.gpl3;

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
