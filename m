From: "zmej420" <zmej420@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allow excluding packages from desktopManager.plasma5
Date: Thu, 14 Sep 2023 17:45:32 +0000
Message-ID: <123822.c1719884943@nixpkgs.nixlore.dev>
In-Reply-To: <123822@nixpkgs.nixlore.dev>
References: <123822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123822#issuecomment-1719884943
X-GitHub-Login: zmej420
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be closed. There was no response but the feature is now in NixOS since https://github.com/NixOS/nixpkgs/commit/6350d8d9b366fd6553dfe2160c4b43c28af97ac4

As of today
services.xserver.desktopManager.plasma5.excludePackages  
or
environment.plasma5.excludePackages if you are on 23.11 unstable
