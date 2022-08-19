From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: init at 0.8.9
Date: Fri, 19 Aug 2022 08:41:20 +0000
Message-ID: <186669.c1220409649@nixpkgs.nixlore.dev>
In-Reply-To: <186669@nixpkgs.nixlore.dev>
References: <186669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186669#issuecomment-1220409649
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You'll have to add services.netbird.enable = true; to your configuration.nix and run sudo nixos-rebuild switch -I /path/to/nixpkgs/with/netbird.

Seems like this does not work with flakes. 

I changed my nixpkgs input in flake.nix to your branch and rebuilt the system - that worked.

I set up two machines with this module, and could see them connected from the web admin interface. However, I could not ping those machines using the `100.x.y.z` IPs provided from each-other. Maybe this is due to something to do with rest of my config (but Tailscale works perfectly). Have you been able to communicate between machines?
