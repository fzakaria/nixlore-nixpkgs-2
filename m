From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegraf: patch go.mod, remove runVend
Date: Sat, 15 Aug 2020 06:08:31 +0000
Message-ID: <95485.rc470943499@nixpkgs.nixlore.dev>
In-Reply-To: <95485.rc470943371@nixpkgs.nixlore.dev>
References: <95485@nixpkgs.nixlore.dev> <95485.rc470943371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95485#discussion_r470943499
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/telegraf/gomod.patch b/pkgs/servers/monitoring/telegraf/gomod.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/go.mod
> ++++ b/go.mod
> +@@ -110,7 +110,7 @@ require (
> + 	github.com/safchain/ethtool v0.0.0-20200218184317-f459e2d13664
> + 	github.com/samuel/go-zookeeper v0.0.0-20180130194729-c4fab1ac1bec // indirect
> + 	github.com/satori/go.uuid v1.2.1-0.20181028125025-b2ce2384e17b // indirect
> +-	github.com/shirou/gopsutil v2.20.5+incompatible
> ++	github.com/shirou/gopsutil v2.20.6+incompatible

Yes, the vendoring was fixed in https://github.com/shirou/gopsutil/pull/889.
