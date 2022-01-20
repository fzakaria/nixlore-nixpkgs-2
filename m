From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Thu, 20 Jan 2022 11:34:22 +0000
Message-ID: <147557.c1017407442@nixpkgs.nixlore.dev>
In-Reply-To: <147557@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#issuecomment-1017407442
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Synthetica9 yes because you could be running X11 instead.

However, I just realized that makes the `=wayland` thing useless :-/ Hmm.

So then depending on your environment you need to set the NIXOS_OZONE correctly, right? How would that be done easily?
