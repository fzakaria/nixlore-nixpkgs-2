From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix reproducibility of dbus interface xml
Date: Thu, 12 May 2022 12:15:14 +0000
Message-ID: <172675.c1124917630@nixpkgs.nixlore.dev>
In-Reply-To: <172675@nixpkgs.nixlore.dev>
References: <172675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172675#issuecomment-1124917630
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Btw Dbus repro was fixed in #172367
> 
> Does it make this patch redundant?

No, the xml generation is done by the systemd c code

https://github.com/systemd/systemd/blob/main/src/libsystemd/sd-bus/bus-introspect.c#L113-L132
