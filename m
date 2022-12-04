From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd: use filtered nixpkgs source
Date: Sun, 04 Dec 2022 10:58:28 +0000
Message-ID: <204178.c1336379312@nixpkgs.nixlore.dev>
In-Reply-To: <204178@nixpkgs.nixlore.dev>
References: <204178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204178#issuecomment-1336379312
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would then use `/etc/installer/nixpkgs`?

Only offline installations need it, and they'd find it through the installation section of the manual. Most users will ignore that section and get up to date sources from the network.

```
  nixpkgs.url = "/etc/installer/nixpkgs";
```

After booting into the system, they can change it themselves instead of it magically changing under their feet.
