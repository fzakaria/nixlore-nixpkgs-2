From: "trobert" <trobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {fprintd,libfprint}-tod: init, plus libfprint-2-tod1-goodix: init at 0.0.6
Date: Fri, 19 Feb 2021 10:56:14 +0000
Message-ID: <104915.c782000232@nixpkgs.nixlore.dev>
In-Reply-To: <104915@nixpkgs.nixlore.dev>
References: <104915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104915#issuecomment-782000232
X-GitHub-Login: trobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works great on a xps 9500 ! :+1: 
I added to my configuration:
```
systemd.services.fprintd.environment = { FP_TOD_DRIVERS_DIR = "${pkgs.libfprint-2-tod1-goodix}/usr/lib/libfprint-2/tod-1"; };
```
