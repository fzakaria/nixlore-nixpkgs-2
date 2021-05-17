From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atop, netatop, nixos/atop: improve packaging and options
Date: Mon, 17 May 2021 12:01:41 +0000
Message-ID: <123053.rc633469544@nixpkgs.nixlore.dev>
In-Reply-To: <123053.rc633151414@nixpkgs.nixlore.dev>
References: <123053@nixpkgs.nixlore.dev> <123053.rc633151414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123053#discussion_r633469544
X-GitHub-Login: pschyska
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

@aanderse Nothing to read up on, just a gut feeling that upstream wouldn't take the patch because it can't be assumed that these are symlinked in general.
