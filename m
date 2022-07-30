From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] showmethekey: init at 1.7.3
Date: Sat, 30 Jul 2022 06:02:02 +0000
Message-ID: <183559.rc933758465@nixpkgs.nixlore.dev>
In-Reply-To: <183559.rc933757595@nixpkgs.nixlore.dev>
References: <183559@nixpkgs.nixlore.dev> <183559.rc933757595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183559#discussion_r933758465
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/showmethekey/default.nix b/pkgs/applications/video/showmethekey/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ninja
> +    cairo
> +    pango
> +    json-glib
> +    pkg-config
> +    libevdev
> +    libinput
> +    libxkbcommon

glib and pango seems like not. sorry i just keep dependencies write by author but forgot check its useful. Should i remove it, or wait next version?
