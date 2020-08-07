From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] xfce.xfce4-vala-panel-appmenu-plugin: 0.7.3.0 -> 0.7.3.2
Date: Fri, 07 Aug 2020 23:33:28 +0000
Message-ID: <94903.c670784161@nixpkgs.nixlore.dev>
In-Reply-To: <94903@nixpkgs.nixlore.dev>
References: <94903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94903#issuecomment-670784161
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee When I try to build this package I get this error:
`/nix/store/r51x5v9wi3pqkrq1bylz37x51msjfj7a-pango-1.45.3-dev/include/pango-1.0/pango/pango-coverage.h:28:10: fatal error: hb.h: No such file or directory`

Searching around it looks like need to "include" hb.h from harfbuzz. I tried this but it does not seem to do the trick:
`configureFlags = [ "CPPFLAGS=-I${harfbuzz}/include/harfbuzz" ];`

Hope you can help :)
