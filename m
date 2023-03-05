From: "dryya" <dryya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Drivers disables Wayland on GNOME-43
Date: Sun, 05 Mar 2023 17:36:31 +0000
Message-ID: <203355.c1455154329@nixpkgs.nixlore.dev>
In-Reply-To: <203355@nixpkgs.nixlore.dev>
References: <203355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203355#issuecomment-1455154329
X-GitHub-Login: dryya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Neon-44 : unfortunately I don't have a solution to your problem, but I wanted to mention that rather than manually adding the kernel parameter, you can set `hardware.nvidia.modesetting.enable = true;`.
