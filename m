From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atlauncher: init at 3.4.28.1
Date: Sun, 11 Jun 2023 13:00:00 +0000
Message-ID: <237183.c1586157141@nixpkgs.nixlore.dev>
In-Reply-To: <237183@nixpkgs.nixlore.dev>
References: <237183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237183#issuecomment-1586157141
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> makeDesktopItem + copyDesktopItems
>
> there are many examples over nixpkgs

I've added a few lines for the same; the menu item now shows, but the icon still does not load (it's blank). I am assuming I'm doing something blatantly wrong?

> BTW in nixpkgs we prefer to package from source code if possible, if not me someone else would say this

I started off with building from source at first; switched to the jar solely because of errors. I will try again as a refactor after this PR, if that works.
