From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feeds: Rename to gnome-feeds
Date: Sun, 11 Apr 2021 08:44:01 +0000
Message-ID: <119067.c817272038@nixpkgs.nixlore.dev>
In-Reply-To: <119067@nixpkgs.nixlore.dev>
References: <119067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119067#issuecomment-817272038
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why gnome-feeds if the upstream project is called gfeeds and other distros do not unanimously call this gnome-feeds?

We have to decide on one of these options. I took `gnome-feeds` because `gfeeds` is only used in the url of the repo, and the majority of the distros use this name. `gfeeds` seems like a name used only internally by the Gnome foundation. Even the README uses `feeds` as the name of the project.

> You are missing an entry into aliases.nix.

From what I know and read:

https://github.com/NixOS/nixpkgs/blob/a73020b2a150322c9832b50baeb0296ba3b13dd7/pkgs/top-level/aliases.nix#L33-L35

Aliases are meant for backwards compatibility but in this case the package hasn't reached stable yet so I think we don't need an alias.
