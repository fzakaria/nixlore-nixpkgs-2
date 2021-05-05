From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Disnix update
Date: Wed, 05 May 2021 21:12:36 +0000
Message-ID: <121823.rc626900432@nixpkgs.nixlore.dev>
In-Reply-To: <121823.patch.1021cd5d6c41@nixpkgs.nixlore.dev>
References: <121823@nixpkgs.nixlore.dev> <121823.patch.1021cd5d6c41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121823#discussion_r626900432
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/disnix/dysnomia/default.nix b/pkgs/tools/package-management/disnix/dysnomia/default.nix
> @@ -1,5 +1,5 @@
>  { lib, stdenv, fetchurl, netcat
> -, systemd ? null, ejabberd ? null, mysql ? null, postgresql ? null, subversion ? null, mongodb ? null, mongodb-tools ? null, influxdb ? null, supervisor ? null, docker ? null
> +, systemd ? null, ejabberd ? null, mysql ? null, postgresql ? null, subversion ? null, mongodb ? null, mongodb-tools ? null, influxdb ? null, supervisor ? null, docker ? null, nginx ? null, s6-rc ? null, xinetd ? null

It wouldn't hurt to add a line break here.
