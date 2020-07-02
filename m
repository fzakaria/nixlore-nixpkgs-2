From: "medusalix" <medusalix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: 0.4 -> 0.5
Date: Thu, 02 Jul 2020 10:18:57 +0000
Message-ID: <91403.rc448900496@nixpkgs.nixlore.dev>
In-Reply-To: <91403.rc445249867@nixpkgs.nixlore.dev>
References: <91403@nixpkgs.nixlore.dev> <91403.rc445249867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91403#discussion_r448900496
X-GitHub-Login: medusalix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -20,7 +25,14 @@ stdenv.mkDerivation rec {
>      "MODPDIR=${placeholder ''out''}/lib/modprobe.d"
>      "SYSDDIR=${placeholder ''out''}/lib/systemd/system"

@jtojnar I found [this](https://salsa.debian.org/md/kmod/-/commit/1a56e3b10f493b93ff09d3f3ec5e3ac73cd13115) commit on Debian's `kmod` packaging repository. It mentions `systemd-modules-load`, which seems to include `/usr/local/lib/modules-load.d` in its search path (see [this](https://github.com/systemd/systemd/commit/223a35581604897185c46dfc184b0fa32916d59b) commit).
