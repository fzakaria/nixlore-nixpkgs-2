From: "xvello" <xvello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages.{mba6x_bl,rtl8812au,rtl8821au,.rtl88x2bu,lttng-modules}: update to latest version
Date: Tue, 25 Jul 2023 14:29:21 +0000
Message-ID: <244620.c1649954230@nixpkgs.nixlore.dev>
In-Reply-To: <244620@nixpkgs.nixlore.dev>
References: <244620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244620#issuecomment-1649954230
X-GitHub-Login: xvello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heya @NickCao, is this PR being backported to 23.05?

6.1.39 has hit 23.05, and one of my hosts is failing when trying to build `/nix/store/mrvcmlbh2gkakrhifrl6kbia9qnh02x7-rtl88x2bu-6.1.39-unstable-2023-03-17.drv`, and it looks like the updated source should build OK:

       >   CC [M]  /build/source/os_dep/linux/rtw_proc.o
       > /build/source/os_dep/linux/wifi_regd.c: In function 'rtw_regd_init':
       > /build/source/os_dep/linux/wifi_regd.c:409:36: error: 'REGULATORY_IGNORE_STALE_KICKOFF' undeclared (first use in this function)
       >   409 |         wiphy->regulatory_flags |= REGULATORY_IGNORE_STALE_KICKOFF;
