From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Fri, 22 Jan 2021 22:49:57 +0000
Message-ID: <100655.c765729999@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-765729999
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding SDL and SDL2 to the provider, but pressure-vessel doesn't copy them anyway. Looking though the log, the only mention I see of SDL is from the Steam Client. Does it work with stock nixpkgs Steam and an older, non-container version of proton?

Also, I've experienced many device recognition issues in the past, even with common console controllers, so maybe it's just some local setting that's different between Steam from my repository and from Flatpak. Usually, it's the combination of enabling support on the Steam Client, on the game preferences, and whether or not to add the Steam Overlay that controls if a device functions.
