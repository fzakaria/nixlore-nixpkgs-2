From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-smartctl-exporter: unstable-2020-11-14 -> 0.9.0
Date: Mon, 07 Nov 2022 22:05:34 +0000
Message-ID: <199773.c1306284027@nixpkgs.nixlore.dev>
In-Reply-To: <199773@nixpkgs.nixlore.dev>
References: <199773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199773#issuecomment-1306284027
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hardening is not at fault.

```
# systemd-run -p DynamicUser=true -p SupplementaryGroups=disk -p AmbientCapabilities=CAP_SYS_ADMIN -t  smartctl --all /dev/nvme0n1
Running as unit: run-u53835.service
Press ^] three times within 1s to disconnect TTY.
smartctl 7.3 2022-02-28 r5338 [x86_64-linux-5.19.17] (local build)
Copyright (C) 2002-22, Bruce Allen, Christian Franke, www.smartmontools.org

=== START OF INFORMATION SECTION ===
Model Number:                       Samsung 980 PRO with Heatsink 2TB
