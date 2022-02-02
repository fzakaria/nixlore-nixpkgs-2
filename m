From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Wed, 02 Feb 2022 23:04:10 +0000
Message-ID: <131891.c1028439768@nixpkgs.nixlore.dev>
In-Reply-To: <131891@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#issuecomment-1028439768
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all.  Sorry it's been a while since I've worked on this.

I've just pushed up my first attempt at writing a setup-hook for translating a`.desktop` entry into a Darwin launcher.  It seems to work well for the packages I've tried it on.  I've also included a change to `element-desktop` so people can see what is now involved in creating a launcher for Darwin (not much at all now really).

Any feedback appreciated!
