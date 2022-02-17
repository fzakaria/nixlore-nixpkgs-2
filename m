From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screensharing support in Wayland with Chromium/Chrome (tracking issue)
Date: Thu, 17 Feb 2022 17:19:43 +0000
Message-ID: <91218.c1043209302@nixpkgs.nixlore.dev>
In-Reply-To: <91218@nixpkgs.nixlore.dev>
References: <91218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91218#issuecomment-1043209302
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ivankovnatsky chromium:
- Under `chrome://flags/`, make sure "WebRTC PipeWire support" is enabled (otherwise it will still be trying to use X11 screen capture)
- Requires selecting an output once for the preview, then again for the capture (https://github.com/emersion/xdg-desktop-portal-wlr/issues/146)
HTH
