From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add gnome41Extensions
Date: Tue, 19 Oct 2021 14:20:57 +0000
Message-ID: <142215.c946774687@nixpkgs.nixlore.dev>
In-Reply-To: <142215@nixpkgs.nixlore.dev>
References: <142215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142215#issuecomment-946774687
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@piegamesde it's currently not possible to upgrade gnomeExtensions default version to 41. For example `dash-to-dock` has currently no 41 support and because of that [extensionOverrides.nix](https://github.com/NixOS/nixpkgs/blob/2bb795bab24f00d60b164ab40b504201a0cefa20/pkgs/desktops/gnome/extensions/extensionOverrides.nix) fails.

https://github.com/NixOS/nixpkgs/blob/9c941ccefcfc12ed926387ce20c0631878ad8941/pkgs/desktops/gnome/extensions/default.nix#L63
