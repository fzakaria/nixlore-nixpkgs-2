From: "johnae" <johnae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: support for webrtc pipewire (needed for wayland native screen sharing support)
Date: Thu, 20 May 2021 15:33:55 +0000
Message-ID: <123724.c845226163@nixpkgs.nixlore.dev>
In-Reply-To: <123724@nixpkgs.nixlore.dev>
References: <123724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123724#issuecomment-845226163
X-GitHub-Login: johnae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On sway you need xdg-desktop-portal-wlr or it won't work. Also, while
Google meet supposedly works in QTWebEngine (needs hangouts extension which
should be part of 5.15.3) I can't get it to work.

I've successfully tested screen sharing on Mozillas gum test page here:

https://mozilla.github.io/webrtc-landing/gum_test.html

Den tors 20 maj 2021 15:53Michele Guerini Rocco ***@***.***>
skrev:

> I've tried to test this but it didn't go well, I'm not a wayland guy so
> that's expected.
>
> Here's what I tried to do. I've built qutewebengine and qutebrowser, which
> did work, installed sway with
>
> programs.sway.enable = true;
> services.pipewire.enable = true;
> xdg.portal.enable = true;
>
> tried sharing the desktop in a Jitsi meeting. This resulted in a bunch of
> WebRTC errors like "No media source" in the console. I guess I must be
> missing something...
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/123724#issuecomment-845144632>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAAG5LDREPYPMOODPU6ZZB3TOUH6HANCNFSM45FOGV6Q>
> .
>
