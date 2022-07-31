From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {asusctl, nixos/asusd}: init
Date: Sun, 31 Jul 2022 01:08:08 +0000
Message-ID: <177940.r1056505136@nixpkgs.nixlore.dev>
In-Reply-To: <177940@nixpkgs.nixlore.dev>
References: <177940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177940#pullrequestreview-1056505136
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on a Zephyrus G14 (GA401QM) and seems to work. Nice work!

I think the graphics switching functionality is doomed to fail as it's going to try to switch out udev rules/X config stuff in files that are either readonly on NixOS or don't exist, but the LED stuff is still worth having.

Reviewed-by: LunNova <LunNova@users.noreply.github.com>
