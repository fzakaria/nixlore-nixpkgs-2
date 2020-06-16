From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway: xwayland: Fractional scaling is broken after suspend
Date: Tue, 16 Jun 2020 09:35:57 +0000
Message-ID: <90535.c644653401@nixpkgs.nixlore.dev>
In-Reply-To: <90535@nixpkgs.nixlore.dev>
References: <90535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90535#issuecomment-644653401
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asbachb yeah, in your case it might be [this](https://github.com/swaywm/wlroots/issues/2221) where suspending / closing the lid has the same effect as turning the monitor off and on again.

I think [this](https://github.com/swaywm/wlroots/issues/988) is the original report in Sway's issue tracker and it seems like there is finally a [merge request to fix this issue](https://gitlab.freedesktop.org/xorg/xserver/-/merge_requests/449).

Anyway, I'll close this issue as this shouldn't be caused by our packaging in Nixpkgs.
