From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lswt: init at 1.0.4
Date: Thu, 15 Dec 2022 19:51:12 +0000
Message-ID: <158529.rc1050075299@nixpkgs.nixlore.dev>
In-Reply-To: <158529.rc1045141017@nixpkgs.nixlore.dev>
References: <158529@nixpkgs.nixlore.dev> <158529.rc1045141017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158529#discussion_r1050075299
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lswt/default.nix b/pkgs/applications/misc/lswt/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    "DESTDIR=${placeholder ''out''}"
> +    "PREFIX="
> +  ];
> +
> +  meta = with lib; {
> +    description = "A command that lists Wayland toplevels";
> +    homepage = "https://git.sr.ht/~leon_plickat/lswt";
> +    license = licenses.gpl3;

@Leon-Plickat `gpl3Only` or `gpl3Plus`?
