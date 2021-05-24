From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unscd: init at 0.53
Date: Mon, 24 May 2021 17:50:08 +0000
Message-ID: <124019.rc638152928@nixpkgs.nixlore.dev>
In-Reply-To: <124019.rc637527107@nixpkgs.nixlore.dev>
References: <124019@nixpkgs.nixlore.dev> <124019.rc637527107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124019#discussion_r638152928
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/unscd/default.nix b/pkgs/os-specific/linux/unscd/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +      url = "https://sources.debian.org/data/main/u/${pname}/${version}-1/debian/patches/no_debug_on_invalidate";
> +      sha256 = "0znwzb522zgikb0mm7awzpvvmy0wf5z7l3jgjlkdpgj0scxgz86w";
> +    })
> +    (fetchpatch {
> +      url = "https://sources.debian.org/data/main/u/${pname}/${version}-1/debian/patches/notify_systemd_about_successful_startup";
> +      sha256 = "1ipwmbfwm65yisy74nig9960vxpjx683l3skgxfgssfx1jb9z2mc";
> +    })
> +    ./remove-old-socket.diff

I don't think there is any proper upstream mailing list I could link to. I sent a patch to the author's personal email address.
