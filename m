From: "luizribeiro" <luizribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collectd cannot be installed on non x86_64-linux because of xen
Date: Fri, 31 Dec 2021 05:42:15 +0000
Message-ID: <148961.c1003276382@nixpkgs.nixlore.dev>
In-Reply-To: <148961@nixpkgs.nixlore.dev>
References: <148961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148961#issuecomment-1003276382
X-GitHub-Login: luizribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put up a PR for this to get this to build again, as I was also running into it.

Should we consider ways of splitting this package further? I'm fairly new to nix, but because all of these are `buildInputs` to `collectd`, aren't we dragging along a ton of dependencies just to install `collectd`?
