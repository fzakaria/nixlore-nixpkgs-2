From: "TheNexusAvenger" <TheNexusAvenger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grapejuice: 7.8.3 -> 7.14.4
Date: Thu, 24 Aug 2023 02:18:46 +0000
Message-ID: <250064.c1690889222@nixpkgs.nixlore.dev>
In-Reply-To: <250064@nixpkgs.nixlore.dev>
References: <250064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250064#issuecomment-1690889222
X-GitHub-Login: TheNexusAvenger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Roblox version 591 released today with the changes to allow WINE to work. The bootstrapper (Roblox installer) is working as of today on a clean install of NixOS in a VM.

In the video below, I have System Monitor open to kill Webview2 processes. For some reason, they will either delay the bootstrapper or will halt it indefinitely until killed. [It has been reported on other distributions](https://gitlab.com/brinkervii/grapejuice/-/issues/493).

https://github.com/NixOS/nixpkgs/assets/13441476/8cf01716-05c9-41a5-940f-edc1734cec22
