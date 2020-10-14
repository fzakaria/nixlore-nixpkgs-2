From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Wed, 14 Oct 2020 05:17:15 +0000
Message-ID: <100402.c708162109@nixpkgs.nixlore.dev>
In-Reply-To: <100402@nixpkgs.nixlore.dev>
References: <100402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100402#issuecomment-708162109
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working here.

I applied this change, removed `xserver.videoDrivers` from my config, and rebooted. Amdgpu driver was loaded.
I'm using an AMD 5700XT.
