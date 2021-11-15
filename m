From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 41 starts in X11 by default
Date: Mon, 15 Nov 2021 11:04:39 +0000
Message-ID: <142882.c968782924@nixpkgs.nixlore.dev>
In-Reply-To: <142882@nixpkgs.nixlore.dev>
References: <142882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142882#issuecomment-968782924
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out yet another thing. Suspending using GNOME 41 Wayland causes my screen to not turn back on after resuming the system. For a long time I thought it was a kernel regression causing it, but found out that suspending while using Wayfire didn't cause this behaviour. Lately I also found out that suspending even with GNOME 41 X11 doesn't trigger the bug.

So my guess is there's more to this problem than just starting in Wayland by default.
