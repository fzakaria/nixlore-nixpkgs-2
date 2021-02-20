From: "srl295" <srl295@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: power.ups does not work correctly for netclient
Date: Sat, 20 Feb 2021 00:08:10 +0000
Message-ID: <113735.c782467341@nixpkgs.nixlore.dev>
In-Reply-To: <113735@nixpkgs.nixlore.dev>
References: <113735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113735#issuecomment-782467341
X-GitHub-Login: srl295
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's a pretty simple workaround:

```
   systemd.services.upsd.enable = false;
   systemd.services.upsdrv.enable = false;
```
