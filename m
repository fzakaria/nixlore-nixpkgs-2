From: "JonnieCache" <JonnieCache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus doesn't know how to open files, unless launched from terminal first
Date: Mon, 15 Sep 2025 10:11:00 +0000
Message-ID: <177900.c3291409647@nixpkgs.nixlore.dev>
In-Reply-To: <177900@nixpkgs.nixlore.dev>
References: <177900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177900#issuecomment-3291409647
X-GitHub-Login: JonnieCache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're using home manager your can do the dbus activation thing this way:

`wayland.windowManager.hyprland.systemd.enable = true;`
