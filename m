From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jstest-gtk: init at master
Date: Sat, 14 Nov 2020 17:16:07 +0000
Message-ID: <103687.rc523441579@nixpkgs.nixlore.dev>
In-Reply-To: <103687.rc523007708@nixpkgs.nixlore.dev>
References: <103687@nixpkgs.nixlore.dev> <103687.rc523007708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103687#discussion_r523441579
X-GitHub-Login: wucke13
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

@jtojnar  Oh yeah, thanks for letting me know - I fixed that just now :smile:
