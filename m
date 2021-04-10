From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feeds: init at 0.16.1
Date: Sat, 10 Apr 2021 17:40:43 +0000
Message-ID: <92339.c817176662@nixpkgs.nixlore.dev>
In-Reply-To: <92339@nixpkgs.nixlore.dev>
References: <92339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92339#issuecomment-817176662
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was there any discussion about the name? Arch and Guix call this package gfeeds ([repology.org/project/gfeeds](https://repology.org/project/gfeeds)), everyone else calls it gnome-feeds ([repology.org/project/gnome-feeds](https://repology.org/project/gnome-feeds)).
> I think we should rename it to gfeeds.

Good point, I was thinking about this myself as well. Let's do it before it reaches stable. Renaming it's `pname` to `gfeeds` and attribute to `gnome-feeds` in: https://github.com/NixOS/nixpkgs/pull/119067
