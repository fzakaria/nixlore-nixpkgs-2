From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teavpn2: init at unstable-2023-07-25
Date: Sat, 05 Aug 2023 23:05:08 +0000
Message-ID: <247271.rc1285132262@nixpkgs.nixlore.dev>
In-Reply-To: <247271.patch.286322cacf9e@nixpkgs.nixlore.dev>
References: <247271@nixpkgs.nixlore.dev> <247271.patch.286322cacf9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247271#discussion_r1285132262
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/teavpn2/nix.patch b/pkgs/tools/networking/teavpn2/nix.patch
> @@ -0,0 +1,14 @@
> [...]
> ++++ b/src/teavpn2/net/linux/iface.c
> +@@ -327,7 +327,8 @@ static __cold __always_inline const char *find_ip_cmd(void)
> + 		"/usr/sbin/ip",
> + 		"/usr/local/bin/ip",
> + 		"/usr/local/sbin/ip",
> +-		"/data/data/com.termux/files/usr/bin/ip"
> ++	    "/data/data/com.termux/files/usr/bin/ip",
> ++       "/run/current-system/sw/bin/ip"

You should probably use tab indentation here like the original file.
