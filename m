From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: Set XDG_CURRENT_DESKTOP=sway
Date: Tue, 11 May 2021 20:03:02 +0000
Message-ID: <122602.c839090489@nixpkgs.nixlore.dev>
In-Reply-To: <122602@nixpkgs.nixlore.dev>
References: <122602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122602#issuecomment-839090489
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `wlroots` sets it now (I should've referred to my updated PR/commit description):
> It isn't necessary to set XDG_SESSION_TYPE=wayland as wlroots
already takes care of it (currently at least for the logind and libseat
session backends, the next wlroots release will require libseat):
https://github.com/swaywm/wlroots/blob/4839664a9209e2829f3f90006065229b5c17007c/backend/session/session.c#L80
