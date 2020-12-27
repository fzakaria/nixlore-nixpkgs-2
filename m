From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: 0.1.5 -> 0.2.0 with init of callaudiod and feedbackd
Date: Sun, 27 Dec 2020 01:21:49 +0000
Message-ID: <107681.rc549050256@nixpkgs.nixlore.dev>
In-Reply-To: <107681.rc549049471@nixpkgs.nixlore.dev>
References: <107681@nixpkgs.nixlore.dev> <107681.rc549049471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107681#discussion_r549050256
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    json-glib
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A daemon to provide haptic (and later more) feedback on events";
> +    homepage = "https://source.puri.sm/Librem5/feedbackd";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ masipcat pacman99 ];

I'm in the maintainer-list.nix, https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix#L6734
