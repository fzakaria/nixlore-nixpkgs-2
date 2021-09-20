From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modules/nix-daemon: Replace daemon(IO)NiceLevel options
Date: Mon, 20 Sep 2021 21:06:09 +0000
Message-ID: <138741.c923309856@nixpkgs.nixlore.dev>
In-Reply-To: <138741@nixpkgs.nixlore.dev>
References: <138741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138741#issuecomment-923309856
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not remove the option altogether and let users set `systemd.services.nix-daemon.serviceConfig.[…]` directly? No need to duplicate all the options
