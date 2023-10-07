From: "n-riesco" <n-riesco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: NixOS 23.05: Received signal 11 SEGV_ACCERR 7fe40a36a75a
Date: Sat, 07 Oct 2023 21:12:59 +0000
Message-ID: <259379.c1751819192@nixpkgs.nixlore.dev>
In-Reply-To: <259379@nixpkgs.nixlore.dev>
References: <259379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259379#issuecomment-1751819192
X-GitHub-Login: n-riesco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've set `services.xserver.displayManager.gdm.wayland = false;`, logged into Gnome Xorg and I can copy and paste in `anki` without a crash.

I guess this points towards `QtWaylandClient` in the stack trace.

I've updated my initial post to make clear this is an issue with `anki` running under Wayland.
