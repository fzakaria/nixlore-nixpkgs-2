From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unscd: init at 0.53
Date: Tue, 01 Jun 2021 08:25:56 +0000
Message-ID: <124019.rc642890671@nixpkgs.nixlore.dev>
In-Reply-To: <124019.rc637527107@nixpkgs.nixlore.dev>
References: <124019@nixpkgs.nixlore.dev> <124019.rc637527107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124019#discussion_r642890671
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

The author hasn't responded so far, I'm inclined to send it to the busybox mailing list and see if anyone can reach the author, or apply the patch.
Edit: Oh.. The unscd author == The main busybox maintainer.
