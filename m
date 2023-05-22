From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssdfs-utils: init at 4.27
Date: Mon, 22 May 2023 16:27:27 +0000
Message-ID: <233413.rc1200749822@nixpkgs.nixlore.dev>
In-Reply-To: <233413.patch.9d666b34082a@nixpkgs.nixlore.dev>
References: <233413@nixpkgs.nixlore.dev> <233413.patch.9d666b34082a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233413#discussion_r1200749822
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ssdfs-utils/default.nix b/pkgs/tools/filesystems/ssdfs-utils/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    autoconf
> +    automake
> +    libtool
> +    libuuid
> +    zlib
> +  ];
> +
> +  preConfigure = "./autogen.sh";

Does `autoreconfHook` work instead of this?
