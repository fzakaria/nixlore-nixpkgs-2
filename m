From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Startx improvements
Date: Sat, 12 Dec 2020 17:14:48 +0000
Message-ID: <100774.rc541675309@nixpkgs.nixlore.dev>
In-Reply-To: <100774.patch.d3113a62b872@nixpkgs.nixlore.dev>
References: <100774@nixpkgs.nixlore.dev> <100774.patch.d3113a62b872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100774#discussion_r541675309
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -654,6 +660,7 @@ self: super:
>            "--with-xkb-bin-directory=${self.xkbcomp}/bin"
>            "--with-xkb-path=${self.xkeyboardconfig}/share/X11/xkb"
>            "--with-xkb-output=$out/share/X11/xkb/compiled"
> +          "--with-log-dir=/var/log"

Why do we override this at compile-time? It's probably not necessary to change anything here (except maybe add a clarification in a comment, depending on the reason), just asking out of curiosity.
