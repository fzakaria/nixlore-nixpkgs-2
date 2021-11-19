From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcolor3 not working on wayland
Date: Fri, 19 Nov 2021 22:27:04 +0000
Message-ID: <146670.c974513857@nixpkgs.nixlore.dev>
In-Reply-To: <146670@nixpkgs.nixlore.dev>
References: <146670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146670#issuecomment-974513857
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added that in, but it made no difference, unfortunately.

I ran it from the terminal so I could see the warnings. Maybe this will help:

```
$ gcolor3

** (gcolor3:892373): WARNING **: 22:20:31.347: Cannot count number of items: Key file does not have group “Colors”


** (gcolor3:892373): WARNING **: 22:20:31.347: Cannot count number of items: Key file does not have group “Colors”


** (gcolor3:892373): WARNING **: 22:20:33.834: Failed to pick color: GDBus.Error:org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.portal.Screenshot” on object at path /org/freedesktop/portal/desktop

```
