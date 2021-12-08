From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM failing to start on boot: white screen, "Please contact a system administrator"
Date: Wed, 08 Dec 2021 07:33:15 +0000
Message-ID: <149539.c988567926@nixpkgs.nixlore.dev>
In-Reply-To: <149539@nixpkgs.nixlore.dev>
References: <149539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149539#issuecomment-988567926
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, the only thing I see is “Session never registered, failing”, could you please also try services.xserver.desktopManager.gnome3.debug = true;

Done.

`journalctl -u display-manager.service`: https://pastebin.com/cac08hgh

`journalctl -u session-c1.scope`: https://pastebin.com/tv170GEX
