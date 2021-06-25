From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Bind mount for /etc/resolv.conf fails often
Date: Fri, 25 Jun 2021 13:23:23 +0000
Message-ID: <126234.c868497094@nixpkgs.nixlore.dev>
In-Reply-To: <126234@nixpkgs.nixlore.dev>
References: <126234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126234#issuecomment-868497094
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same error, but with the localtime file:
```
bwrap: Can't bind mount /oldroot/etc/localtime on /newroot/etc/localtime: No such file or directory
```
This only seems to happen when i launch it on my dedicated GPU tho

EDIT: it seems to happen every time i try to launch the game

EDIT 2: seems to happen with different files now, this time it's /etc/group
