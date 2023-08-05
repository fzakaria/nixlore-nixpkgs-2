From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-manager: 2023-04-02 -> 2023-05-30
Date: Sat, 05 Aug 2023 08:06:01 +0000
Message-ID: <235114.c1666433869@nixpkgs.nixlore.dev>
In-Reply-To: <235114@nixpkgs.nixlore.dev>
References: <235114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235114#issuecomment-1666433869
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not 100% sure, but the common element is people who don't have a Nix channel for home-manager. I am on Arch Linux, but in the bug reports this apparently also seems to happen with system wide HM installs.

I really liked the old packaging, because it meant that home-manager used its own source code for the modules, meaning they were always in sync (and in sync with Nixpkgs). Adding a home-manager channel for the modules has the advantage of getting module system updates more frequently, at the cost of an additional moving part to update in lock-step. (Also I don't really like channels and prefer to use pinned versions as much as possible instead)
