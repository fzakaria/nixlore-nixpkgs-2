From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OctoPrint: Restoring from backup not working
Date: Sun, 26 Nov 2023 12:39:30 +0000
Message-ID: <116473.c1826773505@nixpkgs.nixlore.dev>
In-Reply-To: <116473@nixpkgs.nixlore.dev>
References: <116473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116473#issuecomment-1826773505
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry by the time reading I did not get the full idea of your solution.

I really like the solution and I can confirm it works.

The problem is: this would be a breaking change if we bring your solution into the NixOS-module. We should have an additional little migration script here: https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/services/misc/octoprint.nix#L120
