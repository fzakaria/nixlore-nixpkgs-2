From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpytop: init at 1.0.0
Date: Tue, 04 Aug 2020 14:55:25 +0000
Message-ID: <94625.c668645739@nixpkgs.nixlore.dev>
In-Reply-To: <94625@nixpkgs.nixlore.dev>
References: <94625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94625#issuecomment-668645739
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I added `meta.broken = stdenv.isDarwin;` for now.
> 
> I think you want to set `platforms = platforms.linux` instead?

According to [upstream](https://github.com/aristocratos/bpytop) it should be working on Linux, FreeBSD and OSX, so yes, I think I don't want `platforms.unix` (fixed that), but the `broken` stance should still be correct, shouldn't it?
