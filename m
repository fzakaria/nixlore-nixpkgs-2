From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrome/chromium doesn't launch correctly and breaks other running programs
Date: Mon, 07 Mar 2022 16:10:31 +0000
Message-ID: <162499.c1060860395@nixpkgs.nixlore.dev>
In-Reply-To: <162499@nixpkgs.nixlore.dev>
References: <162499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162499#issuecomment-1060860395
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can launch Chrome when I stop importing `nixos-hardware.nixosModules.common-cpu-intel`.

common-cpu-intel includes `libvdpau-va-gl`. Not sure if it's the cause. I wonder if I could blacklist it. EDIT: I guess not, it's probably a lib, not a driver.
