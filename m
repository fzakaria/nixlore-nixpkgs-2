From: "ic4-y" <ic4-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing from 22.11 to 23.05 has broken libGL
Date: Thu, 15 Jun 2023 15:18:47 +0000
Message-ID: <237938.c1593273241@nixpkgs.nixlore.dev>
In-Reply-To: <237938@nixpkgs.nixlore.dev>
References: <237938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237938#issuecomment-1593273241
X-GitHub-Login: ic4-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume there must be a mistake somewhere. I had the same error with `alacritty`, but my flake is separating home-manager config and system config. I had updated the system, but not rebuilt my home-manager config (which includes `alacritty`). After doing this, the problem went away.
