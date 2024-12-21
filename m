From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some xfce panel plugins don't work unless defined in systemPackages
Date: Sat, 21 Dec 2024 09:38:33 +0000
Message-ID: <89302.c2558065743@nixpkgs.nixlore.dev>
In-Reply-To: <89302@nixpkgs.nixlore.dev>
References: <89302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89302#issuecomment-2558065743
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is changed since https://github.com/xfce-mirror/xfce4-panel/commit/894c6d9f2804092333c0134cebdf293cfefe98a0, on unstable I tested that a `nix profile install nixpkgs#xfce.xfce4-weather-plugin` works for me (see the linked commit for how plugins are searched nowadays, if you are still having issues you can check `XDG_DATA_DIRS` then its `../lib/xfce4/panel/plugins`).
