From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: timesyncd doesn't seem to sync if the clock is too far off (DNSSEC?) - thus breaking all DNS
Date: Mon, 23 May 2022 19:57:59 +0000
Message-ID: <174173.c1135082609@nixpkgs.nixlore.dev>
In-Reply-To: <174173@nixpkgs.nixlore.dev>
References: <174173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174173#issuecomment-1135082609
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I read it right, [their workaround](https://github.com/systemd/systemd/commit/abf4e5c1d3ad767bc0ed67883e8e4d916af095ec) only works for systemd-resolved.  One general workaround is to use hard-coded IP addresses for NTP (our routers actually do that IIRC).
