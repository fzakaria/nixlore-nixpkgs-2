From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atop, netatop, nixos/atop: improve packaging and options
Date: Sun, 16 May 2021 23:38:30 +0000
Message-ID: <123053.rc633155446@nixpkgs.nixlore.dev>
In-Reply-To: <123053.rc633151670@nixpkgs.nixlore.dev>
References: <123053@nixpkgs.nixlore.dev> <123053.rc633151670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123053#discussion_r633155446
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/atop/atopacct.service.patch b/pkgs/os-specific/linux/atop/atopacct.service.patch
> @@ -0,0 +1,7 @@
> +--- a/atopacct.service
> ++++ b/atopacct.service
> +@@ -9,3 +9,3 @@
> + Type=forking
> +-PIDFile=/var/run/atopacctd.pid
> ++PIDFile=/run/atopacctd.pid

see https://github.com/NixOS/nixpkgs/pull/123053#discussion_r633151414
