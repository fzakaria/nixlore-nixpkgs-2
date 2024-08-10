From: "AlephNought0" <AlephNought0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode is set as default for 'inode/directory'. This cannot be configured otherwise
Date: Sat, 10 Aug 2024 16:39:22 +0000
Message-ID: <259239.c2282204429@nixpkgs.nixlore.dev>
In-Reply-To: <259239@nixpkgs.nixlore.dev>
References: <259239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259239#issuecomment-2282204429
X-GitHub-Login: AlephNought0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```ini
> [Removed Associations]
> inode/directory=codium.desktop
> ```
> 
> You're probably looking for something like this, if you're using `xdg-open` (replace `codium` with whatever the desktop file is named as in vscode). Anyway this isn't really what I'd call a bug, just need to read https://wiki.archlinux.org/title/XDG_MIME_Applications and https://wiki.archlinux.org/title/Default_applications and configure accordingly.

This doesn't fix anything. The problem is that when you use specific apps then xdg-open instead of searching for the proper file it goes around everywhere until it finds a cache file with incorrect values. What you suggested in that case won't fix the issue because xdg-open won't even search for the generated mimelist file in the first place.

When functionality breaks because of something and the only way to fix it is by removing the culprit then I believe that it indeed is a bug.
