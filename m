From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` crashes/quits DE/WM
Date: Mon, 22 Nov 2021 15:54:17 +0000
Message-ID: <146727.c975666425@nixpkgs.nixlore.dev>
In-Reply-To: <146727@nixpkgs.nixlore.dev>
References: <146727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146727#issuecomment-975666425
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made this pr for an unrelated issue but could someone test if it helps https://github.com/NixOS/nixpkgs/pull/146964

`systemd.additionalUpstreamSystemUnits = [ "dbus-org.freedesktop.login1.service" ];`
