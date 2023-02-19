From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseaudio: Don't depend on systemd when doing libonly
Date: Sun, 19 Feb 2023 02:44:34 +0000
Message-ID: <195979.c1435826012@nixpkgs.nixlore.dev>
In-Reply-To: <195979@nixpkgs.nixlore.dev>
References: <195979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195979#issuecomment-1435826012
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libOnly already means that systemd isn't a dep

https://github.com/NixOS/nixpkgs/blob/042598f1989709751cab749a94dffdba9e926593/pkgs/servers/pulseaudio/default.nix#L76-L80
