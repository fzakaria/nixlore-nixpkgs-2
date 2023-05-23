From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssdfs-utils: init at 4.27
Date: Tue, 23 May 2023 08:30:09 +0000
Message-ID: <233413.rc1201790353@nixpkgs.nixlore.dev>
In-Reply-To: <233413.rc1200749822@nixpkgs.nixlore.dev>
References: <233413@nixpkgs.nixlore.dev> <233413.rc1200749822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233413#discussion_r1201790353
X-GitHub-Login: ners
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

It works like a charm, thanks!
