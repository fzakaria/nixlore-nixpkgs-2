From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdiskmark: init at 2.3.0
Date: Mon, 01 Aug 2022 09:23:42 +0000
Message-ID: <181605.c1200946557@nixpkgs.nixlore.dev>
In-Reply-To: <181605@nixpkgs.nixlore.dev>
References: <181605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181605#issuecomment-1200946557
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stuff that can get increased privilege need configuration files in root-owned locations, so nix-shell cannot work. This is the case of sudo for example. I'll merge when someone confirms that installation in /etc/configuration.nix works including page-cache flushing.
