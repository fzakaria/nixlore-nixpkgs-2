From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] COSMIC stable 1.8.0
Date: Sat, 12 Dec 2026 19:41:43 +0000
Message-ID: <562003.c7658544075@nixpkgs.nixlore.dev>
In-Reply-To: <562003@nixpkgs.nixlore.dev>
References: <562003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562003#issuecomment-7658544075
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Semi-related to the above, should system76-scheduler be also enabled by default? It is what upstream uses and it does have integration with the rest of the cosmic ecosystem
> 
> [@Yethal](https://github.com/Yethal) Where did you get this information? system76-scheduler is nowhere to be found in [cosmic-epoch](https://github.com/pop-os/cosmic-epoch#components-of-cosmic-desktop). It was used in the GNOME version of PopOS, but it doesn't work properly with the new Rust version of COSMIC because cosmic-comp doesn't report the foreground process to system76-scheduler.
> 
> I ask this because system76-scheduler de-prioritizes some of my interactive applications (like Rnote) and makes them lag.



> system76-power's forced PCI rescan broke Wi-Fi on my system after switching. I think we probably want to differentiate between packages Pop!_OS uses because they target System76 hardware primarily, and packages that COSMIC actually recommends. system76-power appears to be the former — cosmic-session's debian/control doesn't recommend it, for example. Even if it does have exclusive features, I'm not sure a power daemon focused on one manufacturer's hardware makes sense as a default on NixOS.

system76-power is recommended over ppd because some functionality is not available with ppd like the battery threshold functionality.
