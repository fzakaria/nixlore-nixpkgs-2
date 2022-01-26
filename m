From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Wed, 26 Jan 2022 14:03:20 +0000
Message-ID: <147557.c1022226248@nixpkgs.nixlore.dev>
In-Reply-To: <147557@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#issuecomment-1022226248
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos @Synthetica9 I reverted to using =1 because this PR is meant to provide an easy way to use ozone under Wayland until Wayland is better supported.

IMHO we don't need a more generic system because Ozone is still experimental and if you want to try it out you can simply use the commandline or write wrappers.

So is this good to merge as-is?
