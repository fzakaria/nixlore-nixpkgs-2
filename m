From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: 0.1.5 -> 0.2.0 with init of callaudiod and feedbackd
Date: Sun, 27 Dec 2020 01:42:29 +0000
Message-ID: <107681.rc549051872@nixpkgs.nixlore.dev>
In-Reply-To: <107681.rc549049471@nixpkgs.nixlore.dev>
References: <107681@nixpkgs.nixlore.dev> <107681.rc549049471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107681#discussion_r549051872
X-GitHub-Login: SuperSandro2000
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

Not sure why ofborg failed with this error. Maybe you where not at eval time.
