From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atop, netatop, nixos/atop: improve packaging and options
Date: Sun, 16 May 2021 23:03:52 +0000
Message-ID: <123053.rc633151414@nixpkgs.nixlore.dev>
In-Reply-To: <123053.patch.27d323d2813b@nixpkgs.nixlore.dev>
References: <123053@nixpkgs.nixlore.dev> <123053.patch.27d323d2813b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123053#discussion_r633151414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/netatop/netatop.service.patch b/pkgs/os-specific/linux/netatop/netatop.service.patch
> @@ -0,0 +1,7 @@
> +--- a/netatop.service
> ++++ b/netatop.service
> +@@ -11,3 +11,3 @@
> + ExecStopPost=@kmod@/bin/rmmod netatop
> +-PIDFile=/var/run/netatop.pid
> ++PIDFile=/run/netatop.pid

Those should be symlinked to one another.
