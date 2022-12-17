From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs_exporter: init
Date: Sat, 17 Dec 2022 00:00:20 +0000
Message-ID: <186777.rc1051247659@nixpkgs.nixlore.dev>
In-Reply-To: <186777.patch.bea681b54991@nixpkgs.nixlore.dev>
References: <186777@nixpkgs.nixlore.dev> <186777.patch.bea681b54991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186777#discussion_r1051247659
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -127,6 +127,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - [tmate-ssh-server](https://github.com/tmate-io/tmate-ssh-server), server side part of [tmate](https://tmate.io/). Available as [services.tmate-ssh-server](#opt-services.tmate-ssh-server.enable).
>  
> +- [Prometheus ZFS exporter](https://github.com/pdf/zfs_exporter), a Prometheus ZFS exporter that reports datasets' sizes/properties. Available as [services.prometheus.exporters.zfs](#opt-services.prometheus.exporters).

This needs to be moved to 23.05 notes alas
