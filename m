From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The screen backlight of my laptop cannot be changed using nvidia and gnome wayland
Date: Wed, 29 Sep 2021 16:21:13 +0000
Message-ID: <139627.c930331585@nixpkgs.nixlore.dev>
In-Reply-To: <139627@nixpkgs.nixlore.dev>
References: <139627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139627#issuecomment-930331585
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nvidia.NVreg_EnableBacklightHandler=1` doesn't work. Also, I find a random [post](https://forums.developer.nvidia.com/t/nvreg-enablebacklighthandler-removed/176213/2) says this option has been removed.

On gentoo, it works without any kernel options related to nvidia.
