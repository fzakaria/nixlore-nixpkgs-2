From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] busybox: Add a default udhcpc dispatcher script
Date: Tue, 28 Jul 2020 22:01:51 +0000
Message-ID: <92581.rc461913110@nixpkgs.nixlore.dev>
In-Reply-To: <92581.rc461882190@nixpkgs.nixlore.dev>
References: <92581@nixpkgs.nixlore.dev> <92581.rc461882190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92581#discussion_r461913110
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.script b/pkgs/os-specific/linux/busybox/default.script
> @@ -0,0 +1,66 @@
> +#!@bash@/bin/sh

Given how many patches need to applied to this it might ok to just leave this version here.
It might be good to document where it came from though.
