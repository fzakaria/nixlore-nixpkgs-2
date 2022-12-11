From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lswt: init at 1.0.4
Date: Sun, 11 Dec 2022 03:06:19 +0000
Message-ID: <158529.rc1045164493@nixpkgs.nixlore.dev>
In-Reply-To: <158529.rc1045141017@nixpkgs.nixlore.dev>
References: <158529@nixpkgs.nixlore.dev> <158529.rc1045141017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158529#discussion_r1045164493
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

https://git.sr.ht/~leon_plickat/lswt/tree/master/item/LICENSE
