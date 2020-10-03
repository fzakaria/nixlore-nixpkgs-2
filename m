From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE "Switch User" menu item and lock screen button no longer present after systemd 246 update
Date: Sat, 03 Oct 2020 20:52:37 +0000
Message-ID: <98141.c703163349@nixpkgs.nixlore.dev>
In-Reply-To: <98141@nixpkgs.nixlore.dev>
References: <98141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98141#issuecomment-703163349
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to backport the patch in a way that `plasma-workspace` builds, but the patch had no effect.

EDIT: According to comments [here](https://bugs.kde.org/show_bug.cgi?id=423526), the patch also doesn't work with plasma-workspace-5.19, so it seems that upstream _still_ has no patch for this issue.
