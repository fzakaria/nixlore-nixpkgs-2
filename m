From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/dolphin: init
Date: Mon, 18 Sep 2023 13:44:26 +0000
Message-ID: <255675.c1723444537@nixpkgs.nixlore.dev>
In-Reply-To: <255675@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675#issuecomment-1723444537
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now I only include the bare minimal to have anything that already comes with a UI element works. For example I believe `dolphin-plugins` will only add version control commands *after* it is installed. I did not install any of them (as shown in my nixos-config) and did not observe any visual inconsistency.

How about adding an `extraPackages` option with example listing those 3 packages?
