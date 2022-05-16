From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing multiple Eclipse packages leads to collisions and only one XDG desktop item available for app launchers that support XDG desktop items
Date: Mon, 16 May 2022 17:36:14 +0000
Message-ID: <173162.c1127950192@nixpkgs.nixlore.dev>
In-Reply-To: <173162@nixpkgs.nixlore.dev>
References: <173162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173162#issuecomment-1127950192
X-GitHub-Login: yuuyins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was wondering if, at least for the existing eclipse packages, would it be as easy as adding a ${pname} to the wrapper name and desktop item? i'll try experimenting with this later. 

```
$ fd eclipse /run/current-system/sw/
/run/current-system/sw/bin/eclipse
/run/current-system/sw/share/applications/Eclipse.desktop
/run/current-system/sw/share/pixmaps/eclipse.xpm
```
