From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: enable ozone via $NIXOS_OZONE_WL
Date: Thu, 20 Jan 2022 19:04:05 +0000
Message-ID: <147557.r858676185@nixpkgs.nixlore.dev>
In-Reply-To: <147557@nixpkgs.nixlore.dev>
References: <147557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147557#pullrequestreview-858676185
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> @primeos I implemented your idea

Thanks! The diff looks mostly ok to me but it seems like there are some old leftovers?

> We can add --ozone-platform-hint=auto later, if we even want this (since you can specify the platform you want).

Sounds good to me.

> I noticed you're also still checking for WAYLAND_DISPLAY, is that needed now?

Ah, I noticed this too (s. below).

> This means the user needs to be able to set it somewhere. Where?

Users could set it via the NixOS configuration, in their profile, maybe via the Wayland compositor (e.g. possible with Sway), etc.

> I think that's kind of out-of-scope for this PR?

I agree. We can document it but I'd say that part is up to the user. Plus I'd say the situation is the same with `NIXOS_OZONE=1` as we should not set that by default either.
