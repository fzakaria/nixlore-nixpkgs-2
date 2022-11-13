From: "jrgiacone" <jrgiacone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trying to launch polychomatic getting error [qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""]
Date: Sun, 13 Nov 2022 00:12:58 +0000
Message-ID: <200780.c1312601735@nixpkgs.nixlore.dev>
In-Reply-To: <200780@nixpkgs.nixlore.dev>
References: <200780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200780#issuecomment-1312601735
X-GitHub-Login: jrgiacone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works for me on plasma

I made a pull request that fixes the missing library for lixcb, normally i think it is included with plasma, but for window managers that do not use plasma it may be required. I have another issue pending where the icon does not show up.
