From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: support for webrtc pipewire (needed for wayland native screen sharing support)
Date: Thu, 20 May 2021 13:53:16 +0000
Message-ID: <123724.c845144632@nixpkgs.nixlore.dev>
In-Reply-To: <123724@nixpkgs.nixlore.dev>
References: <123724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123724#issuecomment-845144632
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to test this but it didn't go well, I'm not a wayland guy so that's expected.

Here's what I tried to do. I've built qtewebengine and qutebrowser, which did work, installed sway with
```
programs.sway.enable = true;
services.pipewire.enable = true;
xdg.portal.enable = true;
```
tried sharing the desktop in a Jitsi meeting. This resulted in a bunch of WebRTC errors like "No media source" in the console. I guess I must be missing something...
