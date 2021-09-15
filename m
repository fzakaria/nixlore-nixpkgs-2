From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitmask-vpn: init at 0.21.6
Date: Wed, 15 Sep 2021 19:00:59 +0000
Message-ID: <137247.c920297822@nixpkgs.nixlore.dev>
In-Reply-To: <137247@nixpkgs.nixlore.dev>
References: <137247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137247#issuecomment-920297822
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Functions as expected on NixOS. Did not test graphical or QT portions, only VPN connectivity and routing.
> 
> Recommend adding a few statements or comments about how this is expected to function and how users should install it.

@tomberek, thanks for the review! Where would you like me to put such comments?
Now that there is a `/run/current-system/sw/share/applications/riseup-vpn.desktop`, `riseup-vpn` should appear amongst other applications in the desktop manager's XDG menu. Note that the application appears as a systray icon.
