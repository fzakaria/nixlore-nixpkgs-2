From: "fabianx-ai" <fabianx-ai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Tue, 25 Jan 2022 21:05:14 +0000
Message-ID: <122420.c1021607590@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-1021607590
X-GitHub-Login: fabianx-ai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to:

https://lists.gnu.org/archive/html/qemu-devel/2021-11/msg04957.html

With:

>Hmm, so we would have two different behaviours for Linux vs. macOS here.
>
>If there is a symbolic link on host, Linux currently applies the permission
map as xattrs to the destination of the symlink, whereas macOS would map the
permissions as xattrs to the symbolic link itself.
>
>Who is right?

This is just a misread by the maintainer on the difference between f and l as prefix on the functions, where the l is the nofollow.

I verified that everything was translated properly.
