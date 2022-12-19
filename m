From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lswt: init at 1.0.4
Date: Mon, 19 Dec 2022 23:54:50 +0000
Message-ID: <158529.rc1052738906@nixpkgs.nixlore.dev>
In-Reply-To: <158529.rc1052729339@nixpkgs.nixlore.dev>
References: <158529@nixpkgs.nixlore.dev> <158529.rc1052729339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158529#discussion_r1052738906
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lswt/default.nix b/pkgs/applications/misc/lswt/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A command that lists Wayland toplevels";
> +    homepage = "https://git.sr.ht/~leon_plickat/lswt";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ edrex ];
> +    platforms = platforms.linux;

i was just copying platform from other wayland stuff (river, sway). I can't test. Maybe at some point a *bsd user could go through bulk-update supported wayland tools?
