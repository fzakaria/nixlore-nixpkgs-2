From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pacemaker: init
Date: Tue, 08 Mar 2022 19:29:09 +0000
Message-ID: <162535.rc821998449@nixpkgs.nixlore.dev>
In-Reply-To: <162535.rc821815474@nixpkgs.nixlore.dev>
References: <162535@nixpkgs.nixlore.dev> <162535.rc821815474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162535#discussion_r821998449
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/corosync/default.nix b/pkgs/servers/corosync/default.nix
> @@ -32,6 +32,8 @@ stdenv.mkDerivation rec {
>      "--with-logdir=/var/log/corosync"
>      "--enable-watchdog"
>      "--enable-qdevices"
> +    # allows Type=notfiy in the systemd service

thank you
