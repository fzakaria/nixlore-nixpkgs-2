From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland by default now on KDE (??) + clock broken
Date: Thu, 28 Oct 2021 12:34:28 +0000
Message-ID: <143272.c953801549@nixpkgs.nixlore.dev>
In-Reply-To: <143272@nixpkgs.nixlore.dev>
References: <143272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143272#issuecomment-953801549
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for the screen sharing question, applications need wayland support. That really has nothing to do with Plasma or NixOS.

Or well, pipewire support. However screensharing/recording on plasma wayland seems to be broken at the moment (even in OBS which does have explicit support for wayland). Judging from what gets logged in the journal it seems like `xdg-desktop-portal-kde` is not agreeing with kwin about the supported wayland protocols or something.
