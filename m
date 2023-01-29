From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: Pulse without pulseaudio
Date: Sun, 29 Jan 2023 21:09:42 +0000
Message-ID: <181350.c1407770402@nixpkgs.nixlore.dev>
In-Reply-To: <181350@nixpkgs.nixlore.dev>
References: <181350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181350#issuecomment-1407770402
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jansol

> @roberth could you grep for other checks and fix them too? There should be at least the two that I mentioned in my previous comment.

I've changed shairport, which seems like a safe bet, but I haven't done gdm, because the gdm module seems to do some of the pulse service's work, which may or may not apply to pipewire. I don't use gdm, so I have no idea how to test that.
