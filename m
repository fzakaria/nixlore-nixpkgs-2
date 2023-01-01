From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] urbit: 0.7.3 -> 1.15
Date: Sun, 01 Jan 2023 19:50:38 +0000
Message-ID: <208483.rc1059789265@nixpkgs.nixlore.dev>
In-Reply-To: <208483.rc1059694203@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev> <208483.rc1059694203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483#discussion_r1059789265
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/urbit/urbit.nix b/pkgs/misc/urbit/urbit.nix
> @@ -0,0 +1,78 @@
> [...]
> +  # CFLAGS = oFlags ++ [ "-Werror" ];
> +  CFLAGS = oFlags ++ [ "" ];
> +
> +  MEMORY_DEBUG = false;
> +  CPU_DEBUG = false;
> +  EVENT_TIME_DEBUG = false;
> +
> +  inherit enableParallelBuilding doCheck dontStrip;

was activated upstream for debug. Remove it.
