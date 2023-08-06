From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: include fortify-headers before libc includes for musl
Date: Sun, 06 Aug 2023 13:22:06 +0000
Message-ID: <219421.c1666858609@nixpkgs.nixlore.dev>
In-Reply-To: <219421@nixpkgs.nixlore.dev>
References: <219421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219421#issuecomment-1666858609
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to me that what #245550 has done is make _both_ `pkgsMusl` and `pkgsStatic` (i.e. cross) act in the way that prevents `-idirafter` being usable here.

I guess at least it's consistent though.
