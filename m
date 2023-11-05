From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [osu-lazer] The game cannot detect the tablet.
Date: Sun, 05 Nov 2023 11:42:53 +0000
Message-ID: <146636.c1793713115@nixpkgs.nixlore.dev>
In-Reply-To: <146636@nixpkgs.nixlore.dev>
References: <146636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146636#issuecomment-1793713115
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am using X11 and OpenTabletDriver does work as expected with my tablet under windows and arch using that same software. It is probably not a bug in OpenTabletDriver, but just something else also trying to set the cursor position at the same time.

If you're using OpenTabletDriver and not the internal OSU tablet settings you need to disable `High Precision Mouse` (it is enabled in your screenshot). As I said, this is an upstream issue, right now High Precision Mouse under Linux is kinda broken.
