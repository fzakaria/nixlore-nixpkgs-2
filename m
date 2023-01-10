From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-smartctl-exporter: fix nvme scanning
Date: Tue, 10 Jan 2023 13:59:01 +0000
Message-ID: <205165.c1377326129@nixpkgs.nixlore.dev>
In-Reply-To: <205165@nixpkgs.nixlore.dev>
References: <205165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205165#issuecomment-1377326129
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The group assignment comes from udev rule maintained by systemd upstream, see https://github.com/systemd/systemd/blob/0cf2dcf15402c60498165dbd3f14536766c05051/rules.d/50-udev-default.rules.in#L74.

We should probably create an issue an ask whether it would be fine to add nvme char devices into the disk group as well.
