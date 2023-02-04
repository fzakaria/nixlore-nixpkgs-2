From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireplumber: assert hsphfpd to be disabled
Date: Sat, 04 Feb 2023 13:53:48 +0000
Message-ID: <206042.c1416757845@nixpkgs.nixlore.dev>
In-Reply-To: <206042@nixpkgs.nixlore.dev>
References: <206042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206042#issuecomment-1416757845
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli wireplumber prints this on my setup, implying that it is supported with a sufficiently recent and correctly configured bluez:
```
wireplumber[2239]: BlueZ Battery Provider is not available, won't retry to register it. Make sure you are running BlueZ 5.56+ with experimental features to use Battery Provider.
```
