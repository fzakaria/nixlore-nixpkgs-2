From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox, thunderbird, librewolf: Enable wayland support by default
Date: Tue, 15 Nov 2022 20:13:15 +0000
Message-ID: <201359.c1315813451@nixpkgs.nixlore.dev>
In-Reply-To: <201359@nixpkgs.nixlore.dev>
References: <201359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201359#issuecomment-1315813451
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So using `MOZ_ENABLE_WAYLAND=1` also on X11 is fine?
> 
> Does anyone know why firefox doesn't enable this by default itself?
> 
> I've run with MOZ_ENABLE_WAYLAND=1 for a while on Wayland, and it does fix the occasionally black screen / crash on startup, so +1 from me.

Some bugs supposedly:
https://bugzilla.mozilla.org/show_bug.cgi?id=1752398
